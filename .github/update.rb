tag, manifest = ARGV
abort "Invalid release tag" unless tag&.match?(/\Av\d+\.\d+\.\d+\z/)
path = "Formula/agent-desk.rb"
formula = File.read(path)
version = tag.delete_prefix("v")
checksums = File.readlines(manifest).to_h do |line|
  digest, name = line.split
  [name, digest]
end
abort "Expected four archives" unless formula.scan(/sha256 "/).size == 4
formula.sub!(/^  version ".*"$/, %Q(  version "#{version}"))
updated = 0
formula.gsub!(/(agent-desk-v#\{version\}-(.+\.tar\.gz)"\n +sha256 ")[a-f0-9]{64}/) do
  prefix, platform = $1, $2
  digest = checksums.fetch("agent-desk-#{tag}-#{platform}")
  abort "Invalid SHA256 for #{platform}" unless digest.match?(/\A[a-f0-9]{64}\z/)
  updated += 1
  prefix + digest
end
abort "Incomplete release" unless updated == 4
File.write(path, formula)
