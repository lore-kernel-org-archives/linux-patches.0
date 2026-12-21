Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873657;
	b=nc5QKkfV0gt1N62R/Xc46cuBEU7Ulho5V/C+4BwF79e1HziMVHcbxEUtw46CMw7IMh1O
	 OLCjfNIqiQpIcK7mwz6nyL3AXS1i8HOYFmC3cYGkjE2wilkAD7fbILa5UkhlRpCEYFctF
	 YvxdW1iLHxVdj2IPaZo8CMie7CAqnWnVCht4lGvAS5cGw5DoD4TeScFuSmLHJ1TpPmSXz
	 YNuxS06en0Fmu11dVtzhMlO133uSvuUKyo4RMN5tRJWwZaj6je646UaxsD6uVaZCzLrSt
	 7VeFfzPCq/RCFqELpK3WFotiiGqyIDawn0b5saWROZzAr1QBkmiNttUhpZM6D9bpTsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873657;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=SIAtiSCjdkG1PWnhinboOSLVZmuB5NcPbOIm+2dOmZo=;
	b=vA1cepvdjV8up5P6ICa03z4513R9si1I8mxqWtt+gIuLvKHZ/+mQqk6W7SXryUbHGAbG
	 Q0ITbKDFCjZscI9gBVX2znSnDyjuQ7S/LKHh9weiqIZf3Stzbz2aHSHJfQbMOS0Ii9TEw
	 Yq6eo33yvC8YMW/UGXEuk7TKJQyvGZpq4EPS6rPmzr2T+3kGQ7BMIHTS7aK4Pt7oPQdeA
	 FCO/kLpb1L+gYLoSQju/8LCMvD0ZR6srvGAHU01mv4GtjdU5JkZuZ+BTpOkRhUwgOLNRc
	 uvnATHtIAWUBis2eqrUoGDkRFqZ0D9uoOW+MWw4ANHzfRvw83X/wJ8Aw99LEGMD+puQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RibAQU0i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F840607C6A9;
	Mon, 21 Dec 2026 17:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RibAQU0i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 999521F000E4;
	Mon, 21 Dec 2026 17:20:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873657;
	bh=SIAtiSCjdkG1PWnhinboOSLVZmuB5NcPbOIm+2dOmZo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RibAQU0ikhO8stYg2+onkFHD+a6C+0BtGOybmZswmk5x93uI97rrpHek8qFfiLUHr
	 QCm/2jdm8GEPa6R47DJj+AzPtHWpwvmT5aGRZiAjhbiLCRIWzBQ+vJJzg8K2Gk0KM0
	 kopte21UKdK03UPrzUzJ9QeSNm6jk38YPQC1Di9VLU1K9Wo5gU5HiJwAcHcqkqvxC6
	 culvEyd69m/sdeq/m+hdEgEFY15nFe+6IuDbL45iu5DPrkOl4Vxww482arHeXZXoQ8
	 prE86jddwh6pK0Upgu+nWoXlz8zjkAsGHE+OkHamky1LYfn5l/FvIBP9QZf6yw9AVO
	 nQlw9Ho5/QAMA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Felix Fietkau <nbd@nbd.name>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: mac80211_hwsim: reserve headroom for software encryption
Date: Mon, 21 Dec 2026 11:52:45 -0500
Message-ID: <20261221171316.1184659-250-sashal@kernel.org>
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

From: Felix Fietkau <nbd@nbd.name>

[ Upstream commit 6832075ed4efdab62f9c7f4889496151624387ec ]

mac80211_hwsim accepts CCMP and GCMP keys in mac80211_hwsim_set_key()
and encrypts unicast data frames itself in mac80211_hwsim_tx(), through
ieee80211_encrypt_tx_skb(). It asks mac80211 to reserve tailroom for the
MIC, but not headroom for the CCMP or GCMP header.

Reserve the header as driver headroom.

Signed-off-by: Felix Fietkau <nbd@nbd.name>
Link: https://patch.msgid.link/20260930084729.3000295-1-nbd@nbd.name
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `6832075ed4ef` to the checked-out v7.3.6 tree.** Its hwsim
driver can drop encrypted frames because fast transmit leaves too little
room for the encryption header. A user measured 100% packet loss before
the one-line fix and 0% afterward. I verified that the relevant buffer-
sizing and encryption functions match this checkout, that the patch
applies unchanged, and that the patched v7.3.6 driver object builds. The
runtime test was the reporter’s. [Regression report and test
results](https://lore-kernel.gnuweeb.org/regressions/c49badd916f72b505cc
e70ff68df6ab2e776654c.camel@sipsolutions.net/T/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `wifi: mac80211_hwsim`. Action `reserve`.
  The driver declares the transmit headroom it needs to encrypt a frame.
- **1.2 Record:** The complete trailers are `Signed-off-by: Felix
  Fietkau <nbd@nbd.name>`, `Link:
  https://patch.msgid.link/20260930084729.3000295-1-nbd@nbd.name`, and
  `Signed-off-by: Johannes Berg <johannes.berg@intel.com>`. There are no
  other trailers. [Original submission](https://patch.msgid.link/2026093
  0084729.3000295-1-nbd@nbd.name)
- **1.3 Record:** The author explains that hwsim accepts CCMP and GCMP
  keys and handles encryption during transmit. It requests space at the
  end of the packet for the message integrity code, but omits the space
  needed at the front for the encryption header. The message gives no
  affected version, trace, or observed packet-loss rate.
- **1.4 Record:** This is a correctness fix. The understated subject
  describes the buffer reservation. The cipher code establishes the
  consequence of omitting it: a warning and a dropped frame. [Local
  cipher checks](/home/sasha/linux-cve/net/mac80211/wpa.c:462)

### Phase 2 — Diff

- **2.1 Record:** One file,
  `drivers/net/wireless/virtual/mac80211_hwsim_main.c`, one insertion,
  zero deletions. The only modified function is
  `mac80211_hwsim_new_radio()`.
- **2.2 Record:** Before the change, a new hwsim radio leaves
  `hw->extra_tx_headroom` at its zero-initialized value. The patch sets
  it to `IEEE80211_CCMP_HDR_LEN` before hardware registration. This is
  radio initialization. The existing fast-transmit path then includes
  that value when sizing each buffer. [Radio
  initialization](/home/sasha/linux-
  cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:5907) · [Fast-
  transmit sizing](/home/sasha/linux-cve/net/mac80211/tx.c:3866)
- **2.3 Record:** The bug is an undersized transmit buffer. Both CCMP
  and GCMP need eight bytes of headroom. Both cipher functions check the
  available space before pushing the header. A failed check propagates
  as `TX_DROP`, then `-EINVAL`, and hwsim frees the unsent frame.
  [Header lengths](/home/sasha/linux-cve/include/linux/ieee80211.h:1925)
  · [Encryption helper](/home/sasha/linux-cve/net/mac80211/tx.c:5614) ·
  [Driver drop path](/home/sasha/linux-
  cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:2128)
- **2.4 Record:** The value matches both cipher requirements and uses an
  existing driver field. The trade-off is that hwsim declares eight
  bytes of headroom for all its transmit frames, including unencrypted
  ones. A buffer that already has enough room needs no expansion for
  this change. [Field contract](/home/sasha/linux-
  cve/include/net/mac80211.h:3176) · [Buffer resize
  logic](/home/sasha/linux-cve/net/mac80211/tx.c:2055)

### Phase 3 — Git history

- **3.1 Record:** Line blame and the introducing diff identify
  `a536be923191`, which moved CCMP/GCMP transmit encryption into hwsim
  and requested only tailroom. Ancestry checks place its first mainline
  release at v7.1 and confirm it is an ancestor of local `HEAD`.
- **3.2 Record:** There is no `Fixes:` trailer to follow. I inspected
  the introducing commit identified by blame. A later local fix,
  `ad3d4d3d897f`, handles a missing `skb->dev` in the encryption helper.
  Its diff changes interface lookup and leaves buffer sizing unchanged.
- **3.3 Record:** The recent local file history includes TX-status link
  reporting (`f15350104130`) and shutdown handling (`87840d4a3a21`).
  Neither supplies encryption headroom. The candidate has one hunk and
  was submitted individually.
- **3.4 Record:** Felix Fietkau previously contributed hwsim multi-radio
  support (`d2601e34a102`). `MAINTAINERS` lists him for mt76 and
  Johannes Berg for mac80211, including hwsim. [mac80211
  maintainership](/home/sasha/linux-cve/MAINTAINERS:15661) · [mt76
  maintainership](/home/sasha/linux-cve/MAINTAINERS:16742)
- **3.5 Record:** The encryption helper, headroom field, header
  constant, and fast-transmit sizing logic are all present locally. The
  patch requires no prerequisite backport.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the original submission by exact
  patch ID. It found one revision, v1, dated September 30, 2026. The
  retrieved submission thread contains one message and no review
  replies. [Original
  patch](https://patch.msgid.link/20260930084729.3000295-1-nbd@nbd.name)
- **4.2 Record:** Felix sent the patch to `linux-
  wireless@vger.kernel.org` and copied Johannes Berg. Berg signed the
  commit as maintainer. There is no formal `Reviewed-by:` or `Tested-
  by:` trailer.
- **4.3 Record:** In a separate thread, Loïc Kassel reported that
  forwarded CCMP traffic to a simulated station lost all ten test pings
  and generated ten warnings. After applying the one-line change to a
  Fedora v7.2.11 hwsim module, he reported zero loss and zero warnings.
  He disclosed an unrelated beacon-timer change in the test module. I
  found one independent reporter for this regression. [Reporter’s test
  and conditions](https://lore-kernel.gnuweeb.org/regressions/c49badd916
  f72b505cce70ff68df6ab2e776654c.camel@sipsolutions.net/T/)
- **4.4 Record:** The submission was a standalone `[PATCH wireless-
  next]`. The reporter tested the headroom change individually.
- **4.5 Record:** Kassel requested stable consideration. Berg explicitly
  declined to pursue it because the issue affects only hwsim. Thorsten
  Leemhuis suggested the reporter could ask the stable team for a 7.3.y
  backport with the test evidence. Berg’s objection is the strongest
  evidence against inclusion. It concerns the affected population.
  [Stable discussion](https://lore-kernel.gnuweeb.org/regressions/be2e5d
  c3-d41a-4277-b881-1591cc89d026@leemhuis.info/T/)

### Phase 5 — Code semantics

- **5.1 Record:** `mac80211_hwsim_new_radio()` is the sole changed
  function.
- **5.2 Record:** It has two direct callers. `init_mac80211_hwsim()`
  creates the initial radios, and `hwsim_new_radio_nl()` handles a
  userspace request to create another. Both receive the fix.
  [Initialization caller](/home/sasha/linux-
  cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:7633) ·
  [Netlink caller](/home/sasha/linux-
  cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:6966)
- **5.3 Record:** The constructor obtains the hardware structure through
  `ieee80211_alloc_hw_nm()` and later passes it to
  `ieee80211_register_hw()`. The new assignment falls between those
  calls. `__ieee80211_xmit_fast()` reads the driver’s field directly and
  accounts for it before pushing the frame header.
  [Allocation](/home/sasha/linux-
  cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:5704) ·
  [Registration](/home/sasha/linux-
  cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:6143) · [Fast
  transmit](/home/sasha/linux-cve/net/mac80211/tx.c:3881)
- **5.4 Record:** Network-device transmission can take mac80211’s fast
  path. Hwsim receives frames through its TX callback or its queue-
  dequeue loop. For keyed unicast data, `mac80211_hwsim_tx()` calls
  `ieee80211_encrypt_tx_skb()`, which dispatches to the software cipher.
  The reporter observed the failure on forwarded userspace traffic.
  [Network-device entry](/home/sasha/linux-cve/net/mac80211/iface.c:974)
  · [Hwsim queue path](/home/sasha/linux-
  cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:2312) ·
  [Reported traffic](https://lore-kernel.gnuweeb.org/regressions/c49badd
  916f72b505cce70ff68df6ab2e776654c.camel@sipsolutions.net/T/)
- **5.5 Record:** GCMP has the same guard and eight-byte requirement as
  CCMP. A search of the wireless drivers found both calls to
  `ieee80211_encrypt_tx_skb()` in hwsim. The other call handles non-
  unicast-data frames later in the same function. [GCMP
  guard](/home/sasha/linux-cve/net/mac80211/wpa.c:677) · [Second hwsim
  call](/home/sasha/linux-
  cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:2220)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. The local driver accepts all four CCMP/GCMP key
  variants, requests tailroom, enables fast transmit, and omits driver
  headroom. [Local key handling](/home/sasha/linux-
  cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:2085) · [Local
  radio settings](/home/sasha/linux-
  cve/drivers/net/wireless/virtual/mac80211_hwsim_main.c:5907)
- **6.2 Record:** `git apply --check --verbose` succeeded with a 36-line
  offset and no edits. I applied the unchanged diff to a temporary copy
  of the v7.3.6 sources and built `mac80211_hwsim.o` against this
  checkout’s generated headers. The checkout’s `.config` disables hwsim,
  so I enabled it as a module for the isolated object build. I did not
  load the driver or run a local traffic test.
- **6.3 Record:** Local source and path-limited history show no
  equivalent reservation. I also compared the upstream v7.2.11 tag
  underlying the reporter’s test with local `HEAD`. The fast-transmit,
  resize, encryption-helper, CCMP, GCMP, and hwsim key-setting function
  bodies are identical. The differences in `mac80211_hwsim_tx()` concern
  TX-status link reporting.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL.** `CONFIG_MAC80211_HWSIM` is a virtual
  radio driver used to test wireless networking, including hostapd and
  wpa_supplicant. The edit is confined to that driver.
  [Kconfig](/home/sasha/linux-
  cve/drivers/net/wireless/virtual/Kconfig:1) · [Driver
  documentation](/home/sasha/linux-
  cve/Documentation/networking/mac80211_hwsim/mac80211_hwsim.rst:20)
- **7.2 Record:** The path-limited 20-commit history shows active
  maintenance, including TX status, queue draining, and radio shutdown
  fixes. Blame establishes the age of this specific regression
  independently of that activity.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of configured hwsim
  radios sending encrypted traffic. The demonstrated impact is loss of
  connectivity on a simulated wireless link.
- **8.2 Record:** The verified trigger is forwarded CCMP traffic taking
  fast transmit with insufficient buffer space. It was repeatable in the
  reporter’s setup. Creating a radio through netlink requires
  `CAP_NET_ADMIN` in the relevant user namespace. The reporter’s
  traffic-generating process privileges were not established.
  [Permission check](/home/sasha/linux-cve/net/netlink/genetlink.c:1186)
  · [Traffic test](https://lore-kernel.gnuweeb.org/regressions/c49badd91
  6f72b505cce70ff68df6ab2e776654c.camel@sipsolutions.net/T/)
- **8.3 Record:** **HIGH functional impact within the affected setup.**
  Every test packet was lost. The code checks space before writing the
  header, and the evidence establishes a warning and packet drop. It
  does not establish memory corruption or a security vulnerability.
- **8.4 Record:** **High benefit for affected users, low regression
  risk.** The change restores the tested traffic path using one existing
  driver field. The cost is a possible buffer expansion for hwsim
  packets with tight headroom. The patch changes neither shared cipher
  code nor a userspace interface.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for inclusion is the independent before-and-
  after test, matching local failure path, exact header size, clean
  application, and successful object build. Evidence against is the
  simulator-only scope, Berg’s stated position, and the small allocation
  cost. Runtime behavior on this exact checkout, GCMP-specific traffic
  results, and wider incidence remain unverified. Fast transmit passes
  `ENCRYPT_NO` to its resize helper, so this patch establishes the
  headroom guarantee only. The successful CCMP test is evidence for the
  reported case. [Resize logic](/home/sasha/linux-
  cve/net/mac80211/tx.c:2055) · [Fast-transmit call](/home/sasha/linux-
  cve/net/mac80211/tx.c:3881)
- **9.2 Record:** Applying the [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8):

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Both headers are eight bytes.
  Independent CCMP test passed. Local patched object built. |
  | Real user-visible bug | PASS | Forwarded traffic was lost and the
  kernel warned on every test packet. |
  | Important issue | PASS | Complete loss of connectivity on the tested
  path. |
  | Small and contained | PASS | One added assignment in one driver
  constructor. |
  | No new feature or API | PASS | Uses the existing `extra_tx_headroom`
  field. |
  | Applies to this tree | PASS | Unmodified upstream diff applied and
  compiled. |

- **9.3 Record:** No exception category is needed. This is a
  demonstrated functional regression.
- **9.4 Record:** The complete traffic failure, independent test, and
  clean one-line fix outweigh the limited user population. I recommend
  inclusion in this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked repository root, `HEAD`, Makefile version, and `git
describe`. The matching project directory had no memory index. A subject
search scoped to the driver on `origin/master` located the commit. `git
show` confirmed its text and trailers. |
| 2 | `git show --numstat` and the full hunk confirmed `+1/−0`. Read the
field definition, cipher constants, allocation, resize, guard, and drop
paths. |
| 3 | Ran line-range blame, inspected both historical fixes, checked
ancestry against release tags and `HEAD`, and reviewed path-limited file
and author histories. Checked maintainer entries. |
| 4 | Ran `b4 dig -c`, then `-a`, `-w`, and `-m` separately after the
tool rejected combining those modes. Read the original mbox and the
five-message regression thread. Direct web access to the original link
and lore search endpoints failed. `b4` and the archived thread supplied
the messages, recipients, test results, and stable discussion. |
| 5 | Semcode was unavailable. Used source searches and function reads
to verify constructor callers, driver callbacks, TX dispatch, both
cipher guards, and related driver use. |
| 6 | Checked local code, recent file history, ancestry, and the
upstream diff with `git apply --check`. Compared the relevant tagged
function bodies. Built the patched driver in a temporary directory.
`file` and `nm` confirmed the relocatable object and driver symbol. The
tracked driver sources remained unchanged. |
| 7 | Read Kconfig, driver documentation, `MAINTAINERS`, and the latest
20 path-limited subsystem commits. |
| 8 | Cross-checked the reported loss and recovery against the local
error returns, buffer-sizing logic, and netlink capability check. Exact-
tree runtime behavior, GCMP runtime results, unprivileged triggering,
and prevalence remain unverified. |
| 9 | Read the checked-out stable rules and evaluated the six requested
criteria against the code, build, and reporter’s test. |

**YES**

 drivers/net/wireless/virtual/mac80211_hwsim_main.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/virtual/mac80211_hwsim_main.c b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
index 7b9843dc233af..d6db56d5e9847 100644
--- a/drivers/net/wireless/virtual/mac80211_hwsim_main.c
+++ b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
@@ -5909,6 +5909,7 @@ static int mac80211_hwsim_new_radio(struct genl_info *info,
 
 	hw->queues = 5;
 	hw->offchannel_tx_hw_queue = 4;
+	hw->extra_tx_headroom = IEEE80211_CCMP_HDR_LEN;
 
 	ieee80211_hw_set(hw, SUPPORT_FAST_XMIT);
 	ieee80211_hw_set(hw, CHANCTX_STA_CSA);
-- 
2.53.0

