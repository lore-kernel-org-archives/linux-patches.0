Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874874;
	b=KGj3HbFitf3IKE7drz7OiDNqaT+4A5glz5YNQFlOvAufwQSDaXFVhVbeGcGHPLs8BQnn
	 ETvRfKO7ZSbA5fpod9FZCrXAAWCw+gbIS+YGAnyKpyBP0flTO4SAMGo5WRebMhuixvAJw
	 KsqsbgEPgXt/2t0GsYZN/18gMWbtaISymuJ9rn3EoqM/fH/x1iFzckqF960Ts46kZ3OGX
	 0AlKUSm4mUZ88I/VshrQOA4j5lmkPIUtNxY7dFZPDZXZ2MGTr+kgyT6p/TIGiS/yDC34s
	 mUEIW8H5MzndPP97YavC0gqHrOWCT+9HWispV/kOnwNdb3QfAOn2k0K48FtmNWPzCzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=7H174N+XF3Y5/bBB4E2PmqevUHKk0JoatRq6hQTBcoQ=;
	b=LaWQC4qVpo1jd35W7vMpKt4uQojMwwusJYAN6qZWlsD/JimUk1mgNard5tDRQZsLIWo+
	 AOLIXhADCprPN4s4huMXKEMiR7S46w/VSrZq+pPu4NEEKcVwfhZxiXYm5BbBOA0J4AZNv
	 oqx0f5+HXD+nG+XtgQ6g3Iegehp+OfwZwiwUvJJXi6of3b6vh9XpwAWs24djVyyy6S9cL
	 yfW9G5nTiySlLplpn/cbEH1k8ZMQra2/3pDNAh00NAsicN2DlgNku1beIS819iVfCVNzV
	 qGKmcW6MbUYQ2RTywjFsNVTxkw4QZs1T0fOsqTiiqoeuJqx+YSqh4WiMCTsM27qkC1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWKAl2mS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B206084F1A;
	Mon, 21 Dec 2026 17:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWKAl2mS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2048A1F000DE;
	Mon, 21 Dec 2026 17:41:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874874;
	bh=7H174N+XF3Y5/bBB4E2PmqevUHKk0JoatRq6hQTBcoQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OWKAl2mS0g4Ve1iYygSI+KGJdKPIR8lDVf/SykHWA0xNA8uICPGoaAGJK2qsWxVTO
	 G9X5ueElelGZMIzv/LxGVc4bfCCIu9tf9Kba58bPq6Qh/iMF5JVtbEIQnZifoGETc4
	 PiGlYtGsESIW5mCOYaaxpUBfqWRibbpRFerQQqfyoKNjcH5mlQc/ls7wOVWP2oCV2q
	 yZjBMNSg+DtWXSq0ZCgRBnuXQDwBG14ZFOHpIRvb0mx8c1HlboNipKqSjv3Rg46FOL
	 cN5oAcSozEinYEXuLu1InISJ/+LnM/Q2ub5gTB0uSA3IGWVGxi+lcbGplTOhqKpFBg
	 mVxp/lN/gH9LA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Rokas Juras <asrokasjuras@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] rndis_host: enable RX aggregation for OnePlus Nord CE 2
Date: Mon, 21 Dec 2026 12:03:46 -0500
Message-ID: <20261221171316.1184659-911-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Rokas Juras <asrokasjuras@gmail.com>

[ Upstream commit f688218baa7128a1ef3f8377679fc5fcbc22fa2e ]

USB tethering on the OnePlus Nord CE 2 (IV2201, USB ID 22d9:2766)
running Android 13 has download speeds of approximately 2mbps
with the default 2048-byte receive limit.

The phone's published RNDIS code only enables packet batching
when the computer reports a receive limit above 2048 bytes.
Testing shows that increasing this limit to 2560 bytes
restores normal speeds.

Add a quirk for USB device 22d9:2766 to use and advertise a
receive buffer of at least 16 KiB. This fits the phone code's default
batch of ten packets at a 1500-byte MTU.

Tested on 7.3.0-rc5 with the affected phone, including reconnecting
USB tethering. Download speeds with the change exceed 100mpbs.

Link: https://github.com/OnePlusOSS/android_kernel_oneplus_mt6877/blob/3c1e3d432d0c35afa7fded974b50fa6617219e0f/drivers/usb/gadget/function/f_rndis.c#L538-L551
Link: https://github.com/OnePlusOSS/android_kernel_oneplus_mt6877/blob/3c1e3d432d0c35afa7fded974b50fa6617219e0f/drivers/usb/gadget/function/u_ether.c#L869-L874
Signed-off-by: Rokas Juras <asrokasjuras@gmail.com>
Link: https://patch.msgid.link/20261005074852.76818-1-asrokasjuras@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `f688218baa71` to the checked-out v7.3.6 tree.** The OnePlus
Nord CE 2 already binds to this driver, but the receive limit it gets
disables packet batching in the phone’s firmware. The author measured
about 2 Mbit/s before the fix and over 100 Mbit/s afterward. The patch
applies cleanly, and I compiled the patched driver object against this
checkout. The throughput and reconnection results come from the author’s
hardware test. [Original submission](https://patch.msgid.link/2026100507
4852.76818-1-asrokasjuras@gmail.com)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `rndis_host`, action `enable`. The intent is
  to restore USB tethering download speed on the OnePlus Nord CE 2 by
  enabling receive aggregation.
- **1.2 Record:** The committed message has two `Signed-off-by`
  trailers, Rokas Juras `<asrokasjuras@gmail.com>` and Jakub Kicinski
  `<kuba@kernel.org>`. Its three `Link` trailers point to the [phone’s
  RNDIS initialization](https://github.com/OnePlusOSS/android_kernel_one
  plus_mt6877/blob/3c1e3d432d0c35afa7fded974b50fa6617219e0f/drivers/usb/
  gadget/function/f_rndis.c#L538-L551), [phone’s transmit batching logic
  ](https://github.com/OnePlusOSS/android_kernel_oneplus_mt6877/blob/3c1
  e3d432d0c35afa7fded974b50fa6617219e0f/drivers/usb/gadget/function/u_et
  her.c#L869-L874), and [original submission](https://patch.msgid.link/2
  0261005074852.76818-1-asrokasjuras@gmail.com). There are no other
  committed trailers.
- **1.3 Record:** The author tested model IV2201 on Android 13 with
  Linux 7.3.0-rc5. The reported default was 2,048 bytes. A separate test
  at 2,560 bytes restored normal speed. The submitted 16 KiB fix
  exceeded 100 Mbit/s and was tested across a tethering reconnect. The
  message reports degraded downloads without a crash or error trace.
  [Hardware test report](https://patch.msgid.link/20261005074852.76818-
  1-asrokasjuras@gmail.com)
- **1.4 Record:** Although the subject says “enable,” this fixes an
  observed interoperability problem. The local driver already matches
  the phone’s interface and already processes batched RNDIS packets.
  [Local tethering match](/home/sasha/linux-
  cve/drivers/net/usb/rndis_host.c:685) · [Local batch
  parser](/home/sasha/linux-cve/drivers/net/usb/rndis_host.c:505)

### Phase 2 — Diff analysis

- **2.1 Record:** `drivers/net/usb/rndis_host.c` changes by +21/−0 and
  `include/linux/usb/rndis_host.h` by +3/−2. The only function body
  changed is `generic_rndis_bind()`. The remaining changes define a
  driver profile, a USB match, and a quirk bit. [Commit
  diff](https://git.kernel.org/netdev/net-next/c/f688218baa71)
- **2.2 Record:** The bind hunk retains the existing receive-size
  calculation, then gives flagged devices a 16,384-byte minimum before
  writing `RNDIS_INIT.max_transfer_size`. The profile hunk copies the
  generic callbacks and sets the quirk bit. The ID-table hunk places
  `22d9:2766` with interface `e0/01/03` ahead of the generic tethering
  match. The header hunk adds bit `4` and preserves existing values `1`
  and `2`. [Commit diff](https://git.kernel.org/netdev/net-
  next/c/f688218baa71)
- **2.3 Record:** The firmware tests **strictly greater than 2,048**. At
  exactly 2,048 it disables multi-packet transfers. Its default packet-
  count limit is ten. Ten ordinary 1,500-byte payloads with 14-byte
  Ethernet and 44-byte RNDIS headers total 15,580 bytes, which fits in
  16 KiB. [Firmware threshold and packet-count check](https://github.com
  /OnePlusOSS/android_kernel_oneplus_mt6877/blob/3c1e3d432d0c35afa7fded9
  74b50fa6617219e0f/drivers/usb/gadget/function/f_rndis.c#L538-L551) ·
  [Default packet count](https://github.com/OnePlusOSS/android_kernel_on
  eplus_mt6877/blob/3c1e3d432d0c35afa7fded974b50fa6617219e0f/drivers/usb
  /gadget/function/f_rndis.c#L70-L72) · [RNDIS
  header](/home/sasha/linux-cve/include/linux/usb/rndis_host.h:41)
- **2.4 Record:** The fix keeps the host’s promise to the phone
  consistent with the buffer it actually supplies. `usbnet` uses
  `rx_urb_size` for both the skb allocation and the bulk-IN request.
  `max_t()` also preserves any larger calculated size. The concrete
  trade-off is a larger individual allocation on matching interfaces.
  [Receive allocation and URB setup](/home/sasha/linux-
  cve/drivers/net/usb/usbnet.c:498)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the receive-size calculation and
  advertisement to `ad55d71a3d44`, first present in v2.6.21. The generic
  tethering match came from `7e99eeddb35c`, first present in v2.6.27.
  Both are ancestors of local `HEAD`. These dates establish the history
  of the host code. The earliest affected phone firmware is unverified.
- **3.2 Record:** The final commit has no `Fixes:` trailer. The mailed
  patch did name `7e99eeddb35c` and also carried `Assisted-by: LLM`. I
  inspected the named commit. It added the `e0/01/03` tethering match
  that sends this phone to the generic profile. The receive-size formula
  predates it. The intervening file history yielded no OnePlus-specific
  fix. [Original submission](https://patch.msgid.link/20261005074852.768
  18-1-asrokasjuras@gmail.com)
- **3.3 Record:** Recent local changes include `965a251f23ff` in the
  receive parser and `c847ff789f01` and `3dfc7fe1d553` for Telit device
  matching and power management. All are present here. The OnePlus
  change is standalone.
- **3.4 Record:** The author-filtered USB-networking history returned no
  earlier commit by Rokas Juras on local `HEAD` and only this patch
  through the candidate. Juras supplied the hardware test. Kicinski, the
  committing signatory, is listed as a networking-driver maintainer.
  [Local MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:18896)
- **3.5 Record:** No prerequisite backport was identified. Both local
  files are byte-identical to the candidate’s parent versions, the quirk
  bit is available, and the patched object compiles.

### Phase 4 — Mailing list and external evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID. It found one v1
  submission dated October 5, 2026. The full thread contains the
  author’s patch and a Patchwork bot reply. It contains no human review
  objection, revision request, or stable nomination. [Patch thread](http
  s://lore.kernel.org/netdev/20261005074852.76818-1-
  asrokasjuras@gmail.com/)
- **4.2 Record:** `b4 dig -w` listed the networking maintainers Andrew
  Lunn, David Miller, Eric Dumazet, Jakub Kicinski, and Paolo Abeni, as
  well as Greg Kroah-Hartman and the netdev, linux-usb, and linux-kernel
  lists. The evidence establishes distribution and Kicinski’s sign-off.
  There is no independent `Reviewed-by` or `Tested-by` trailer.
  [Original submission](https://patch.msgid.link/20261005074852.76818-1-
  asrokasjuras@gmail.com)
- **4.3 Record:** The author’s submission is the hardware report. The
  linked vendor sources independently confirm both the threshold and the
  use of packet-count and transfer-length limits during batching. I
  found one documented tester and no separate bug report. [Firmware init
  ialization](https://github.com/OnePlusOSS/android_kernel_oneplus_mt687
  7/blob/3c1e3d432d0c35afa7fded974b50fa6617219e0f/drivers/usb/gadget/fun
  ction/f_rndis.c#L538-L551) · [Batch-length logic](https://github.com/O
  nePlusOSS/android_kernel_oneplus_mt6877/blob/3c1e3d432d0c35afa7fded974
  b50fa6617219e0f/drivers/usb/gadget/function/u_ether.c#L869-L874)
- **4.4 Record:** Revision, author, subject, and USB-ID searches found
  the same single-patch thread. No companion patch or later revision
  surfaced.
- **4.5 Record:** Stable-archive searches for the model and USB ID
  returned no matches. A control query on the same archive returned the
  Linux 7.3.5 announcement. I found no stable-specific technical
  objection or nomination. [Stable-list
  search](https://lore.kernel.org/stable/?q=%22OnePlus+Nord+CE+2%22)

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `generic_rndis_bind()` is the only modified function.
  `rndis_rx_aggregation_info` is constant data.
- **5.2 Record:** The only direct in-tree caller found was
  `rndis_bind()`. The USB core returns the first matching ID.
  `usbnet_probe()` reads that entry’s `driver_info` and calls its bind
  callback during interface probe. [USB matching](/home/sasha/linux-
  cve/drivers/usb/core/driver.c:817) · [Probe
  callback](/home/sasha/linux-cve/drivers/net/usb/usbnet.c:1824) ·
  [RNDIS bind wrapper](/home/sasha/linux-
  cve/drivers/net/usb/rndis_host.c:460)
- **5.3 Record:** `generic_rndis_bind()` calls
  `usbnet_generic_cdc_bind()`, obtains the endpoint packet size with
  `usb_maxpacket()`, and sends the initialization request through
  `rndis_command()`. The existing `rndis_rx_fixup()` loops over received
  messages and passes frames up through `usbnet_skb_return()`. [Bind
  implementation](/home/sasha/linux-
  cve/drivers/net/usb/rndis_host.c:290) · [Receive
  implementation](/home/sasha/linux-
  cve/drivers/net/usb/rndis_host.c:495)
- **5.4 Record:** Enabling tethering presents the USB interface. Probe
  negotiates the receive limit, `rx_submit()` posts buffers of that
  size, and `rx_process()` invokes the RNDIS parser on received traffic.
  Ordinary downloads on an established tether exercise the affected
  path. [Receive submission](/home/sasha/linux-
  cve/drivers/net/usb/usbnet.c:498) · [Receive
  dispatch](/home/sasha/linux-cve/drivers/net/usb/usbnet.c:576)
- **5.5 Record:** The driver already uses `driver_info->data` for 2Wire
  status polling and ZTE MAC handling. The neighboring AX88179 driver
  also sets device-specific receive sizes. The candidate uses an
  established mechanism. [RNDIS profiles](/home/sasha/linux-
  cve/drivers/net/usb/rndis_host.c:615) · [AX88179 receive
  sizing](/home/sasha/linux-cve/drivers/net/usb/ax88179_178a.c:1619)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138`. The local bind function directly advertises the
  calculated size, and the phone’s interface falls through to the
  generic tethering entry. [Receive limit](/home/sasha/linux-
  cve/drivers/net/usb/rndis_host.c:346) · [Tethering
  entry](/home/sasha/linux-cve/drivers/net/usb/rndis_host.c:685)
- **6.2 Record:** `git apply --check --index` passed for both files
  without adjustment. An isolated Kbuild produced `rndis_host.o` against
  the checkout’s prepared headers. I verified the patched header
  dependency and the new profile symbol in the object.
- **6.3 Record:** Local source and path-limited history searches found
  neither an entry for this USB ID nor an equivalent aggregation
  override. The prepared local `.config` disables `CONFIG_USB_USBNET`,
  so that particular build configuration does not expose the driver. The
  source-tree fix applies to v7.3.6 builds that enable RNDIS host
  support. [Driver configuration](/home/sasha/linux-
  cve/drivers/net/usb/Kconfig:399)

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL**, USB networking. The behavior change is
  confined to an existing driver and requires the specified vendor,
  product, class, subclass, and protocol match.
- **7.2 Record:** `MAINTAINERS` describes USB networking as receiving
  “Odd Fixes.” The recent 20-commit local subsystem history includes
  active maintenance of usbnet and individual drivers. The RNDIS file
  itself has substantially less churn. [USB networking
  maintainership](/home/sasha/linux-cve/MAINTAINERS:28297)

### Phase 8 — Impact and risk

- **8.1 Record:** The verified affected population is users tethering
  through the OnePlus Nord CE 2 IV2201 on Android 13 with RNDIS host
  support enabled. The match uses USB descriptors, so other firmware
  presenting the same identifiers also receives the quirk. Its behavior
  was not independently tested.
- **8.2 Record:** The trigger is ordinary USB tethering followed by
  download traffic. It does not depend on timing or fault injection.
  Once the link is configured, an unprivileged application can
  experience the slowdown through normal network traffic. [Hardware repo
  rt](https://patch.msgid.link/20261005074852.76818-1-
  asrokasjuras@gmail.com)
- **8.3 Record:** **MEDIUM severity**, a large, measured throughput loss
  on a working connection. The author reported about 2 Mbit/s before the
  fix and over 100 Mbit/s with it. [Hardware report](https://patch.msgid
  .link/20261005074852.76818-1-asrokasjuras@gmail.com)
- **8.4 Record:** **High benefit for affected users, low backport
  risk.** The main cost is increasing an individual RX allocation from
  the reported 2 KiB to 16 KiB. On high- and SuperSpeed links, usbnet
  calculates queue depth inversely with receive-buffer size. Allocation
  failure already has a recovery path. Memory-pressure behavior on the
  phone was not measured. [Queue sizing](/home/sasha/linux-
  cve/drivers/net/usb/usbnet.c:367) · [Allocation failure
  handling](/home/sasha/linux-cve/drivers/net/usb/usbnet.c:516)

### Phase 9 — Synthesis

- **9.1 Record:** The case for backporting rests on the measured
  hardware benefit, independently confirmed firmware threshold, existing
  host batch parser, precise USB match, and clean applicability. The
  counterweights are larger individual allocations and test coverage
  limited to one documented phone and firmware. Local hardware
  throughput, memory-pressure performance, and behavior on other
  firmware remain unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:10)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Firmware threshold verified,
  advertised and allocated sizes agree, author tested transfer speed and
  reconnect, local object compiled. |
  | Fixes a real user-visible bug | PASS | The author measured severe
  download degradation on an identified phone. |
  | Important enough for stable | PASS | The local rules explicitly
  recognize hardware quirks. The measured impact is substantial for
  affected users. |
  | Small and contained | PASS | +24/−2 across two related files, one
  changed function, 62 diff lines including standard context and
  headers. |
  | No new feature or public API | PASS | The existing driver, protocol,
  and batch parser are reused through an internal device flag. |
  | Applies to this checkout | PASS | Both preimages match exactly and
  the indexed dry run passed. |

- **9.3 Record:** The applicable exception is a **hardware-specific
  interoperability quirk**. The new ID entry selects a corrected receive
  limit for hardware the driver already handles.
- **9.4 Record:** The measured improvement and narrow match justify the
  allocation trade-off on v7.3.6. No prerequisite or backport adjustment
  is needed.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the checkout with `git describe HEAD`, `git rev-parse
HEAD`, and the Makefile. Located the candidate by path-limited subject
search on `origin/master` and read its complete message and trailers.
The matching project directory had no `memory/` index. |
| 2 | Compared both pairs of Git blobs, inspected each hunk, ran `git
show --numstat` and `git show --check`, and counted the standard-context
diff. Confirmed the size floor, match fields, callback profile, flag
values, line counts, and header sizes. |
| 3 | Blamed the sizing, ID-table, and header lines. Inspected both
historical commits and checked release boundaries and local ancestry
with `git merge-base --is-ancestor`. Searched file, function, author,
and intervening history with path restrictions. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` variants. An
independent `b4 mbox` fetch confirmed both thread messages. Direct web
access to some archive pages failed, and one direct b4 library
invocation failed to initialize its configuration. The b4 CLI and
liblore searches supplied the thread, revisions, recipients, and stable-
list results. Read both pinned vendor files from their raw sources. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source
inspection to trace USB matching, bind callbacks, control transfer, RX
allocation, URB submission, frame delivery, and sibling quirk patterns.
|
| 6 | Compared local `HEAD` with the candidate parent on both paths,
checked working-tree contents, ran `git apply --check --index`, and
inspected Kconfig and `.config`. Temporary-inode exhaustion interrupted
some commands. The retries completed. A repeated object build resolved
the header-dependency check and confirmed `rndis_rx_aggregation_info`
with `nm`. |
| 7 | Read the USB-networking and networking-driver `MAINTAINERS`
entries and inspected the most recent 20 commits under
`drivers/net/usb/`. |
| 8 | Cross-checked the author’s measurements against firmware batching
conditions and inspected usbnet queue sizing and allocation failure
handling. No local handset benchmark, firmware comparison, or pressure
test was performed. |
| 9 | Compared the evidence against the checkout’s stable rules,
including the express hardware-quirk category. The verdict uses the
documented handset result and verified local code. |

**YES**

 drivers/net/usb/rndis_host.c   | 21 +++++++++++++++++++++
 include/linux/usb/rndis_host.h |  5 +++--
 2 files changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/net/usb/rndis_host.c b/drivers/net/usb/rndis_host.c
index 37d4865f5c5e6..b001bc83475ab 100644
--- a/drivers/net/usb/rndis_host.c
+++ b/drivers/net/usb/rndis_host.c
@@ -345,6 +345,11 @@ generic_rndis_bind(struct usbnet *dev, struct usb_interface *intf, int flags)
 
 	dev->rx_urb_size = dev->hard_mtu + (dev->maxpacket + 1);
 	dev->rx_urb_size &= ~(dev->maxpacket - 1);
+
+	/* some devices require a receive limit above 2048 for RX aggregation */
+	if (dev->driver_info->data & RNDIS_DRIVER_DATA_RX_AGGREGATION)
+		dev->rx_urb_size = max_t(size_t, dev->rx_urb_size, 16 * 1024);
+
 	u.init->max_transfer_size = cpu_to_le32(dev->rx_urb_size);
 
 	net->netdev_ops = &rndis_netdev_ops;
@@ -612,6 +617,17 @@ static const struct driver_info	rndis_info = {
 	.tx_fixup =	rndis_tx_fixup,
 };
 
+static const struct driver_info	rndis_rx_aggregation_info = {
+	.description =	"RNDIS device",
+	.flags =	FLAG_ETHER | FLAG_POINTTOPOINT | FLAG_FRAMING_RN | FLAG_NO_SETINT,
+	.data =		RNDIS_DRIVER_DATA_RX_AGGREGATION,
+	.bind =		rndis_bind,
+	.unbind =	rndis_unbind,
+	.status =	rndis_status,
+	.rx_fixup =	rndis_rx_fixup,
+	.tx_fixup =	rndis_tx_fixup,
+};
+
 static const struct driver_info	rndis_poll_status_info = {
 	.description =	"RNDIS device (poll status before control)",
 	.flags =	FLAG_ETHER | FLAG_POINTTOPOINT | FLAG_FRAMING_RN | FLAG_NO_SETINT,
@@ -649,6 +665,11 @@ static const struct driver_info	rndis_info_lowpower = {
 
 static const struct usb_device_id	products [] = {
 {
+	/* OnePlus Nord CE 2 */
+	USB_DEVICE_AND_INTERFACE_INFO(0x22d9, 0x2766,
+				      USB_CLASS_WIRELESS_CONTROLLER, 1, 3),
+	.driver_info = (unsigned long)&rndis_rx_aggregation_info,
+}, {
 	/* 2Wire HomePortal 1000SW */
 	USB_DEVICE_AND_INTERFACE_INFO(0x1630, 0x0042,
 				      USB_CLASS_COMM, 2 /* ACM */, 0x0ff),
diff --git a/include/linux/usb/rndis_host.h b/include/linux/usb/rndis_host.h
index 489cfb1d00f61..3eaf57a9b282d 100644
--- a/include/linux/usb/rndis_host.h
+++ b/include/linux/usb/rndis_host.h
@@ -182,8 +182,9 @@ struct rndis_keepalive_c {	/* IN (optionally OUT) */
 #define FLAG_RNDIS_PHYM_WIRELESS	0x0002
 
 /* Flags for driver_info::data */
-#define RNDIS_DRIVER_DATA_POLL_STATUS	1	/* poll status before control */
-#define RNDIS_DRIVER_DATA_DST_MAC_FIXUP	2	/* device ignores configured MAC address */
+#define RNDIS_DRIVER_DATA_POLL_STATUS		1	/* poll status before control */
+#define RNDIS_DRIVER_DATA_DST_MAC_FIXUP		2	/* device ignores configured MAC address */
+#define RNDIS_DRIVER_DATA_RX_AGGREGATION	4	/* needs RX limit > 2048 */
 
 extern void rndis_status(struct usbnet *dev, struct urb *urb);
 extern int
-- 
2.53.0

