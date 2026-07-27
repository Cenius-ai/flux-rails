# frozen_string_literal: true
#
# Flux seed data — idempotent, rich demo content for every screen.
# Creates 6 podcasts and 20+ episodes with varied titles, descriptions, and dates.

require "faker"

puts "== Seeding Flux demo data =="

# ── Podcasts ──────────────────────────────────────────────

podcasts_data = [
  {
    title: "The Stack Overflow",
    description: "A deep dive into software architecture, infrastructure decisions, and the stories behind major tech outages. Hosted by former SREs who have seen it all — from cascading failures at 3 AM to the quiet elegance of a well-tuned load balancer.",
    image_url: "/podcast-art/stack-overflow.svg",
    website: "https://thestackoverflow.fm"
  },
  {
    title: "Syntax Error",
    description: "Weekly conversations with the developers shaping modern web tooling. We explore compiler design, bundler internals, and the JavaScript ecosystem with the people who build the tools you use every day. No hype, just honest engineering talk.",
    image_url: "/podcast-art/syntax-error.svg",
    website: "https://syntaxerror.fm"
  },
  {
    title: "Kernel Panic",
    description: "A podcast about systems programming, operating systems, and the low-level world that powers everything. From the Linux kernel mailing list drama to Rust-in-the-kernel experiments, we cover what happens below userspace.",
    image_url: "/podcast-art/kernel-panic.svg",
    website: "https://kernelpanic.show"
  },
  {
    title: "Data Crunch",
    description: "Interviews with data engineers, ML researchers, and analytics leaders building the modern data stack. We discuss pipelines, lakes, warehouses, and the eternal question: batch or streaming?",
    image_url: "/podcast-art/data-crunch.svg",
    website: "https://datacrunch.tech"
  },
  {
    title: "Deploy Friday",
    description: "Casual Friday conversations about developer experience, platform engineering, and the craft of shipping software. Each episode features a guest who shares their team's deploy pipeline, horror stories, and what they changed to make it boring.",
    image_url: "/podcast-art/deploy-friday.svg",
    website: "https://deployfriday.dev"
  },
  {
    title: "The Security Review",
    description: "A practitioner's look at application security, threat modeling, and secure development. We skip the FUD and focus on what engineers actually need to know — from OWASP top 10 to supply-chain hardening.",
    image_url: "/podcast-art/security-review.svg",
    website: "https://securityreview.show"
  }
]

podcasts = podcasts_data.map do |attrs|
  Podcast.find_or_create_by!(title: attrs[:title]) do |p|
    p.description = attrs[:description]
    p.image_url = attrs[:image_url]
    p.website = attrs[:website]
  end
end

puts "  Podcasts: #{Podcast.count}"

# ── Episodes ──────────────────────────────────────────────

episodes_data = [
  # The Stack Overflow
  { podcast: podcasts[0], title: "The Great CDN Outage of 2024", description: "We reconstruct the Fastly outage that took down half the internet. What happened in those 49 minutes, how the incident commander triaged the blast radius, and the configuration change that triggered it all. Plus: what every engineering team should take away about caching layer resilience.", audio_url: "https://audio.sample.fm/stack-overflow/cdn-outage.mp3", days_ago: 3 },
  { podcast: podcasts[0], title: "Migrating from Monolith to Microservices Without Losing Your Mind", description: "A candid conversation with an engineering director who led a 2-year migration from a Rails monolith to 40+ services. The mistakes they made in the first 6 months, why they almost reverted, and the strangler fig pattern that finally made it work.", audio_url: "https://audio.sample.fm/stack-overflow/monolith-migration.mp3", days_ago: 10 },
  { podcast: podcasts[0], title: "Why Your Database Is Slower Than You Think", description: "We profile a production PostgreSQL instance and walk through query plan analysis, index selection, and connection pooling. The team shares their postmortem from a Black Friday incident where a missing composite index caused a 40-minute outage.", audio_url: "https://audio.sample.fm/stack-overflow/slow-database.mp3", days_ago: 17 },
  { podcast: podcasts[0], title: "On-Call: The Pager That Changed Everything", description: "Three senior engineers share their worst on-call stories — from the intern who ran DROP TABLE in production to the latent bug that triggered at exactly 2 AM on New Year's Day. A practical discussion about alert fatigue, runbooks, and building a healthy on-call culture.", audio_url: "https://audio.sample.fm/stack-overflow/on-call.mp3", days_ago: 24 },

  # Syntax Error
  { podcast: podcasts[1], title: "Inside the Bun Bundler", description: "Jarred Sumner joins us to discuss building a JavaScript bundler from scratch in Zig. We cover the performance tricks that make Bun's bundler 10x faster than esbuild, the challenges of Node.js compatibility, and what's coming in Bun 2.0.", audio_url: "https://audio.sample.fm/syntax-error/bun-bundler.mp3", days_ago: 5 },
  { podcast: podcasts[1], title: "The State of CSS in 2025", description: "Container queries, cascade layers, view transitions, and the new CSS color functions. We survey the features that finally landed across browsers and discuss which ones are production-ready. Spoiler: oklch() is glorious and you should use it today.", audio_url: "https://audio.sample.fm/syntax-error/css-2025.mp3", days_ago: 12 },
  { podcast: podcasts[1], title: "TypeScript 6.0: What's Actually Changing", description: "The TypeScript team shipped a major release and the internet had opinions. We cut through the noise: exact what's new in the type system, which breaking changes will affect your codebase, and the new compiler optimizations that cut build times by 30%.", audio_url: "https://audio.sample.fm/syntax-error/typescript-6.mp3", days_ago: 19 },
  { podcast: podcasts[1], title: "Rust for JavaScript Developers", description: "A practical introduction to Rust for web developers who have never touched a systems language. We build a small CLI tool together, explain ownership and borrowing with real analogies, and discuss when Rust is (and isn't) the right choice for your next project.", audio_url: "https://audio.sample.fm/syntax-error/rust-for-js.mp3", days_ago: 26 },

  # Kernel Panic
  { podcast: podcasts[2], title: "The Linux Kernel Contribution Workflow", description: "Greg Kroah-Hartman walks us through how patches flow from a developer's machine into Linus's tree. We trace a real commit through mailing lists, review cycles, the linux-next integration tree, and the eventual merge window. Essential listening for anyone who wants to contribute to the kernel.", audio_url: "https://audio.sample.fm/kernel-panic/contribution-workflow.mp3", days_ago: 2 },
  { podcast: podcasts[2], title: "eBPF: The Superpower You're Not Using", description: "eBPF lets you run sandboxed programs in the kernel without changing kernel source. We explore real production use cases: observability at Netflix, DDoS mitigation at Cloudflare, and a startup that built an entire networking product on eBPF.", audio_url: "https://audio.sample.fm/kernel-panic/ebpf.mp3", days_ago: 9 },
  { podcast: podcasts[2], title: "Memory Management Deep Dive", description: "From virtual addresses to page tables to the OOM killer — we unpack how the Linux kernel manages physical memory. Includes a walkthrough of /proc/meminfo, what each field actually means, and why your container got killed even though free -m showed plenty of RAM.", audio_url: "https://audio.sample.fm/kernel-panic/memory-mgmt.mp3", days_ago: 16 },

  # Data Crunch
  { podcast: podcasts[3], title: "Building a Real-Time Feature Store", description: "The ML platform team at a large fintech shares their architecture for serving features at 10ms p99. We discuss online/offline consistency, the trade-offs between Redis and DynamoDB for the serving layer, and how they handle backfilling without bringing down production.", audio_url: "https://audio.sample.fm/data-crunch/feature-store.mp3", days_ago: 1 },
  { podcast: podcasts[3], title: "The Modern Data Stack Is Too Expensive", description: "An honest conversation about data infrastructure costs. One company cut their Snowflake bill by 60% by moving transformation workloads to DuckDB. Another switched from Fivetran to a weekend of Python scripts. We discuss where the modern data stack delivers value and where it's just expensive plumbing.", audio_url: "https://audio.sample.fm/data-crunch/expensive-stack.mp3", days_ago: 8 },
  { podcast: podcasts[3], title: "Stream Processing with Apache Flink", description: "A practical guide to stateful stream processing. We build a fraud detection pipeline live: ingestion from Kafka, watermarking for late-arriving data, state TTL configuration, and the checkpointing strategy that recovered 3 TB of state after a cluster failure.", audio_url: "https://audio.sample.fm/data-crunch/flink.mp3", days_ago: 15 },

  # Deploy Friday
  { podcast: podcasts[4], title: "Shipping 100 Times a Day", description: "How a 12-person startup ships to production every 10 minutes. Their CI pipeline runs in 90 seconds, feature flags control every rollout, and they haven't had a rollback in 8 months. We discuss the cultural and technical practices that make this possible.", audio_url: "https://audio.sample.fm/deploy-friday/shipping-100x.mp3", days_ago: 4 },
  { podcast: podcasts[4], title: "The Platform Engineering Manifesto", description: "Platform teams are the new DevOps. We discuss what a great internal platform looks like: golden paths, self-service infrastructure, and the developer portal that reduced onboarding from 3 weeks to 2 days. Includes real metrics from teams at Spotify, Monzo, and a stealth startup.", audio_url: "https://audio.sample.fm/deploy-friday/platform-manifesto.mp3", days_ago: 11 },
  { podcast: podcasts[4], title: "Docker Is Dead, Long Live Containers", description: "A survey of the post-Docker container landscape: Podman, Finch, nerdctl, and Kubernetes-native alternatives. We discuss rootless containers, the OCI specification, and why Docker's business model shift is accelerating the migration.", audio_url: "https://audio.sample.fm/deploy-friday/docker-dead.mp3", days_ago: 18 },

  # The Security Review
  { podcast: podcasts[5], title: "Supply Chain Attacks Are Getting Worse", description: "We analyze the XZ Utils backdoor — how a multi-year social engineering campaign nearly compromised every Linux server. The timeline, the lucky discovery, and the uncomfortable question: how many other maintainers are being cultivated right now?", audio_url: "https://audio.sample.fm/security-review/supply-chain.mp3", days_ago: 6 },
  { podcast: podcasts[5], title: "WebAuthn and the Passwordless Future", description: "Passkeys are finally shipping everywhere. We explain the WebAuthn protocol, how resident keys work, and why recoverability is the hardest problem. Includes a live demo of registering and authenticating with a YubiKey on a Rails app.", audio_url: "https://audio.sample.fm/security-review/webauthn.mp3", days_ago: 13 },
  { podcast: podcasts[5], title: "Threat Modeling for Teams That Don't Have Time", description: "A 90-minute threat modeling workshop compressed into a podcast. We use the four-question framework on a real e-commerce system: what are we building, what can go wrong, what are we going to do about it, and did we do a good enough job?", audio_url: "https://audio.sample.fm/security-review/threat-modeling.mp3", days_ago: 20 },
  { podcast: podcasts[5], title: "Zero Trust Architecture in Practice", description: "Beyond the buzzword: how a healthcare startup implemented zero-trust networking, SPIFFE-based service identity, and short-lived certificates across their Kubernetes clusters. The migration took 18 months and broke everything twice — here's what they learned.", audio_url: "https://audio.sample.fm/security-review/zero-trust.mp3", days_ago: 27 },
]

episodes_data.each do |data|
  Episode.find_or_create_by!(title: data[:title], podcast_id: data[:podcast].id) do |ep|
    ep.description = data[:description]
    ep.audio_url = data[:audio_url]
    ep.published_at = Time.current - data[:days_ago].days - rand(0..23).hours
  end
end

puts "  Episodes: #{Episode.count}"
puts "== Seeding complete =="
