Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874120;
	b=rZOCPu941eBIHvi/762Vpaucf0hmEgRBZhE472Yp8Z4RNz++f0bbMjhvJFX22ywd3LSG
	 NoMO2xgLtLFQNjQX0lL2g7+vGvszBg9O9IiAEfNl68EAJBsGQXjOI/FmSXQLVR5BBQYua
	 akQbYqCEPinP3rkFAXuANBq4NT5TeALgE5vwEoqibtyCnm/Kq79q9hmgE7Q0hYKqpcsSY
	 4xig9cq8kAtVRjhpuQ3u2rrave70wejrsGLJ5E/joUOtphyESR7XtWu3wX8ncw7/C8h6Z
	 az638lbGYOjgOji+adZo78HbPy/s4pIRTEWwi579RuGF0dZEWkEhARwbq3KQP9016PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874120;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=W9iCpPVSjxgdXqoaaHiPp25QLXt+v2C7QyoCamRB1rg=;
	b=aT/uj4TN1eXV3p7lvs+7g9Xvlu4tnZ7+IvPu57iFWuDdechrjt3i8d2vCYGPSBDJJEqY
	 cXnZkLY+a8Q+UftJBYaY8ZfaX+GtKShvQ5O/ugqpOR7Z/1razvHwK82JxZrtJTOXWO1nL
	 1CFrwqXhf5SfFyukvfkGwjWMp7jymax8LGAeQMl82FxAIrnx/0JtFeTVP6gNQPVCqGc7i
	 vjB+dtbG/H845qcnnP3cOKi/spv6pSYpSe6PXGyDGe+SMkq2P0YS39PBXijDzRN3PsH6r
	 rkZg5G20FDIOY5drX1qb44HCu/FnV0NhZg68yNJFITu4J8GOR0r0UPe18hTDt/JdbZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SA88RnOS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F2760929F2;
	Mon, 21 Dec 2026 17:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SA88RnOS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10B761F000DB;
	Mon, 21 Dec 2026 17:28:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874120;
	bh=W9iCpPVSjxgdXqoaaHiPp25QLXt+v2C7QyoCamRB1rg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SA88RnOSAmuuINnmJdK2hGHUtHt7QXsdHz9oJYVD9LMVd349eXJKL0PHIGxIN9s1E
	 9QHlSSMZI9y8AVVK+lnST9c8arfslbRgWL0rfhQ8PwkMSeQhxJ34MqzAUNrAWpd28A
	 0SOFPWZKTgqV7cyFkh54MYYvCBaIsL1Nf5I6EJfcwwFYUzA1/C5fmeJOb8jRAGNkg7
	 or/4S51yqrM8M0DdQZmctJUJcsi4sjA4NCe5q/cpBkdugN039WikiNre4k3KKEfCv9
	 qSgcfo7pw/vv9ULpfTEJ+jx/+1I6hPnkMopc1y1UNa5Cvrs0H2rOBRxYQeCnhBeF9g
	 v3av7t6CFEmPA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Divyanshu Jha <divyanshuj2006@gmail.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	oliver@neukum.org,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	linux-usb@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] net: usb: cdc_ncm: add Apple Silicon MacBook Air (05ac:1903) device ID
Date: Mon, 21 Dec 2026 11:56:46 -0500
Message-ID: <20261221171316.1184659-491-sashal@kernel.org>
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

From: Divyanshu Jha <divyanshuj2006@gmail.com>

[ Upstream commit a8d0451967fc0a34c4b0c21368986a81b4e14862 ]

The Apple Silicon MacBook Air exposes a CDC-NCM interface (05ac:1903)
when connected host-to-host over USB-C.

The device tested is an Apple MacBook Air (13-inch, M1, 2020), Model A2337
(MacBookAir10,1) with an Apple M1 chip. Unlike
commit a5148bc2fa27 ("net: usb: cdc_ncm: add Apple Mac USB-C direct networking quirk")
which hypothesized all Apple Silicon Macs share PID 0x1905 ("Mac"), this
M1 MacBook Air exposes PID 0x1903 with iProduct string "MacBook Air".

Like other Apple CDC-NCM peripherals (0x1902 and 0x1905), Apple's
firmware omits the CDC status interrupt endpoint. This causes the
standard cdc_ncm probe to fail with a missing endpoint error:

  cdc_ncm 1-7:1.0: bind() failure
  cdc_ncm: probe of 1-7:1.0 failed with error -22

Add device ID 05ac:1903 to cdc_devs binding to
apple_private_interface_info so the driver bypasses the interrupt
check and initializes host-to-host networking successfully:

  cdc_ncm 1-7:1.0 usb0: register 'cdc_ncm' at usb-...,
  CDC NCM (Apple Private), ...

Relevant 'lsusb -v' descriptor output:

  Device Descriptor:
    bcdUSB               2.10
    idVendor           0x05ac Apple, Inc.
    idProduct          0x1903 MacBook Air
    bcdDevice           10.01
    iManufacturer           1 Apple Inc.
    iProduct                2 MacBook Air
    Configuration Descriptor:
      Interface Descriptor:
        bInterfaceNumber        0
        bInterfaceClass         2 Communications
        bInterfaceSubClass     13 CDC NCM
        bNumEndpoints           0
      Interface Descriptor:
        bInterfaceNumber        1
        bInterfaceClass        10 CDC Data
        bNumEndpoints           2
      Interface Descriptor:
        bInterfaceNumber        2
        bInterfaceClass         2 Communications
        bInterfaceSubClass     13 CDC NCM
        bNumEndpoints           0
      Interface Descriptor:
        bInterfaceNumber        3
        bInterfaceClass        10 CDC Data
        bNumEndpoints           2

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Divyanshu Jha <divyanshuj2006@gmail.com>
Link: https://patch.msgid.link/20261024122051.14427-1-divyanshuj2006@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `a8d0451967fc` to the checked-out **Linux v7.3.6** tree
(`1a0388846138`). Its CDC-NCM driver has the Apple private-interface
profile, but the M1 MacBook Air’s `05ac:1903` interfaces fall through to
a generic profile that requires a status endpoint the device does not
provide. The six-line patch applies cleanly. The author documented
successful network-interface registration on the affected hardware.
[Hardware report and
patch](https://lists.openwall.net/netdev/2026/10/24/83)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `net: usb: cdc_ncm`. Action `add`. The intent
is to match the MacBook Air’s USB product ID to the existing Apple
profile. |
| 1.2 Tags | `Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>` · `Signed-
off-by: Divyanshu Jha <divyanshuj2006@gmail.com>` · `Link: https://patch
.msgid.link/20261024122051.14427-1-divyanshuj2006@gmail.com` · `Signed-
off-by: Jakub Kicinski <kuba@kernel.org>`. No `Fixes`, `Reported-by`,
`Tested-by`, `Acked-by`, or stable `Cc` trailer. |
| 1.3 Body | The author identified a 13-inch M1 MacBook Air, model A2337
(`MacBookAir10,1`). Its descriptors show zero endpoints on NCM control
interfaces **0 and 2**, and two endpoints each on data interfaces **1
and 3**. The author reported bind failure before the patch and `usb0`
registration afterward. The test kernel version was unspecified.
[Original submission](https://lists.openwall.net/netdev/2026/10/24/83) |
| 1.4 Hidden fix | The subject describes a device-ID addition. The body
explicitly documents its user-visible purpose: recovering a USB network
interface that fails to register. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `drivers/net/usb/cdc_ncm.c`, **6
additions, 0 deletions**. Only the `cdc_devs[]` table changes. |
| 2.2 Before and after | During normal USB probe, the generic NCM match
selects `cdc_ncm_info`. The two new entries take precedence for
`05ac:1903` interfaces 0 and 2 and select
`apple_private_interface_info`. [Local ID table and generic
fallback](/home/sasha/linux-cve/drivers/net/usb/cdc_ncm.c:2001) |
| 2.3 Mechanism | `cdc_ncm_bind_common()` requires bulk IN and OUT for
both profiles. It requires a status endpoint only when `FLAG_LINK_INTR`
is set. The generic profile sets that flag. The Apple private profile
omits it. [Endpoint check](/home/sasha/linux-
cve/drivers/net/usb/cdc_ncm.c:937) · [Profile
definitions](/home/sasha/linux-cve/drivers/net/usb/cdc_ncm.c:1918) |
| 2.4 Quality | The USB match macro checks vendor, product, and
interface number. Both entries correspond to control interfaces in the
descriptor dump. The patch reuses the full Apple profile, including its
existing `FLAG_SEND_ZLP` behavior. Regression exposure is confined to
those matches. [Match definition](/home/sasha/linux-
cve/include/linux/usb.h:1077) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | The original driver, `900d495a189d` (first released in
v2.6.38), required a status endpoint. `3ec8d7572a69` (v6.11) introduced
the conditional check and Apple private profile. `a5148bc2fa27` (v7.1)
added Mac PID `1905`, and `746fc0787f61` (v7.3) added `1902`. This is a
missing hardware ID. The first kernel on which someone observed the
`1903` failure is unknown. |
| 3.2 Fixes target | No `Fixes:` target. I inspected the body’s
reference, `a5148bc2fa27`, and verified it is an ancestor of local
`HEAD`. It added entries specifically for `1905`. |
| 3.3 File history | The relevant follow-up was the analogous `1902`
addition. The latest local file change, `8b70445ba6d5`, concerns
transmit-side netpoll handling. The candidate is a standalone patch. |
| 3.4 Author | The scoped `drivers/net/usb/` author search found this
candidate upstream and no earlier commit by Divyanshu Jha in the local
history. `MAINTAINERS` names Oliver Neukum for USB CDC Ethernet and
Jakub Kicinski among the networking maintainers. [USB CDC
maintainership](/home/sasha/linux-cve/MAINTAINERS:28189) · [Networking
maintainership](/home/sasha/linux-cve/MAINTAINERS:18896) |
| 3.5 Prerequisites | The conditional endpoint check, Apple profile,
match macro, and neighboring Mac entries all exist locally. No
prerequisite patch is needed. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` found v1 by patch ID. Nicolai
Buchwitz requested the exact model, descriptors, probe logs, and a
correction to the table name in the message. Jakub Kicinski invited
resubmission to `net` and explicitly identified pure ID additions as
acceptable for stable. V2 supplied the evidence and retained the same
six-line change. V2 is the revision linked to the commit. I found no
technical NAK. [V1 discussion](https://lore.landau.one/lkml/aee715a0295e
51cf132e8897459ebb19@tipi-net.de/T/) · [V2 thread](https://lore-
kernel.gnuweeb.org/linux-
usb/179323440682.1500896.2425926317481165612.git-patchwork-
notify@kernel.org/T/) |
| 4.2 Reviewers and recipients | `b4 dig -w` confirmed Oliver Neukum and
`netdev` were addressed, with Buchwitz, the networking maintainers,
`linux-usb`, and `linux-kernel` included. Buchwitz supplied the review
tag. Kicinski participated directly. [Review exchange](https://lore.land
au.one/lkml/aee715a0295e51cf132e8897459ebb19@tipi-net.de/T/) |
| 4.3 Bug report | The submission itself contains the hardware report
and before-and-after logs. It documents one tested machine. The success
excerpt establishes registration on interface 0. Independent testing,
registration on interface 2, and packet transfer were not separately
demonstrated. [Hardware
report](https://lists.openwall.net/netdev/2026/10/24/83) |
| 4.4 Series | V1 and v2 are revisions of one patch. The posted diff and
the upstream commit contain the same two table entries. [V2 submission
and changelog](https://lore-kernel.gnuweeb.org/linux-
usb/179323440682.1500896.2425926317481165612.git-patchwork-
notify@kernel.org/T/) |
| 4.5 Stable discussion | Kicinski’s stable-suitability comment is
verified. Searches of the stable archive did not establish a separate
nomination or objection. Direct archive access was intermittent, so that
search is inconclusive. [Maintainer’s reply](https://lore.landau.one/lkm
l/aee715a0295e51cf132e8897459ebb19@tipi-net.de/T/) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions changed | None. The changed object is the static
`cdc_devs[]` table. |
| 5.2 Callers and context | `cdc_ncm_driver.id_table` references the
table. During interface probe, USB core’s `usb_match_id()` returns the
first matching static entry and passes it to the driver’s `usbnet_probe`
callback. [USB probe](/home/sasha/linux-
cve/drivers/usb/core/driver.c:345) · [First-match
lookup](/home/sasha/linux-cve/drivers/usb/core/driver.c:817) · [Driver
registration](/home/sasha/linux-cve/drivers/net/usb/cdc_ncm.c:2136) |
| 5.3 Callees | `usbnet_probe()` takes `driver_info` from the matched
entry and calls its bind callback. Both profiles use `cdc_ncm_bind()`,
which calls `cdc_ncm_bind_common()`. That function finds the endpoints
and enforces the profile’s requirements. A bind error exits probe before
`register_netdev()`. [Bind dispatch](/home/sasha/linux-
cve/drivers/net/usb/usbnet.c:1822) · [NCM bind](/home/sasha/linux-
cve/drivers/net/usb/cdc_ncm.c:1067) · [Network
registration](/home/sasha/linux-cve/drivers/net/usb/usbnet.c:1906) |
| 5.4 Reachability | Connecting the Mac in the reported USB-C networking
mode reaches the driver through ordinary USB enumeration and interface
probe. No userspace networking command is needed to reach the failing
check. [USB interface creation](/home/sasha/linux-
cve/drivers/usb/core/message.c:2275) · [Observed
probe](https://lists.openwall.net/netdev/2026/10/24/83) |
| 5.5 Similar patterns | The local `1902` and `1905` entries select the
same private profile for interfaces 0 and 2. The iPhone and iPad entries
also distinguish private from tethering interfaces. [Existing Apple
matches](/home/sasha/linux-cve/drivers/net/usb/cdc_ncm.c:2001) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6`, consistent with
the Makefile. The local table lacks `1903`, and the generic profile
still requires the missing status endpoint. |
| 6.2 Backport difficulty | **Clean apply.** The local `cdc_ncm.c` and
the candidate’s upstream parent have the identical Git blob
`3bd7cb66f3fc`. `git apply --check --index` succeeded on the upstream
diff. No adjustment is needed. |
| 6.3 Equivalent fixes | A local USB-network-driver ID search found no
`0x1903`. The scoped file-history search found no MacBook Air fix. The
existing Mac matches specify different product IDs. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this decision. The change affects
a hardware-specific match in the USB CDC-NCM network driver. |
| 7.2 Activity | The latest 20 local `drivers/net/usb/` commits include
USB-network fixes through November 23, 2026. The most recent CDC-NCM
change addressed netpoll. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Linux hosts using `CONFIG_USB_NET_CDC_NCM` with a
Mac presenting `05ac:1903` in the reported USB-C mode. The driver
depends on `USB_USBNET`. [Local Kconfig](/home/sasha/linux-
cve/drivers/net/usb/Kconfig:258) |
| 8.2 Trigger | Ordinary probe of the authorized device with the
reported endpoint layout. The failure follows from the descriptor and
selected flags, without a timing window. A user with physical access can
initiate the connection. |
| 8.3 Severity | **MEDIUM overall, with complete loss of this networking
function on the reported device.** The local missing-endpoint path logs
`bind() failure` and returns `-ENODEV` (`-19`). The author’s log gives
`-22`. I could verify the bind failure mechanism, but could not
reconcile that numeric difference with this checkout. [Local error
return](/home/sasha/linux-cve/drivers/net/usb/cdc_ncm.c:987) · [Reported
log](https://lists.openwall.net/netdev/2026/10/24/83) |
| 8.4 Risk–benefit | **High benefit for the affected hardware, very low
regression risk.** The change enables interface registration using an
established profile, with the match limited to one vendor/product pair
and two interface numbers. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the documented probe
failure and successful registration, the descriptor-to-table match, two
local Mac precedents, maintainer review, and exact applicability. The
limits are one documented hardware test, no independent packet-transfer
result, and the unexplained errno difference. The local code establishes
the endpoint rejection independently of the reported error number.

**9.2 Record:** The checked-out stable rules explicitly admit device-ID
additions and hardware quirks. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15)

| Criterion | Result |
|---|---|
| 1. Obviously correct and tested | **PASS** — both entries match the
submitted descriptors, and the author documented successful registration
on the A2337. |
| 2. Real user-visible bug | **PASS** — bind failure prevents the USB
network device from appearing. |
| 3. Important issue | **PASS** — complete loss of the affected USB
networking function, covered by the hardware exception. |
| 4. Small and contained | **PASS** — six added lines in one static
table. |
| 5. No new feature or API | **PASS** — the entries select an existing
driver profile. |
| 6. Applies to the local tree | **PASS** — identical preimage and
successful index-aware dry run. |

**9.3 Record:** The exception is a **new USB device ID in an existing
driver**, selecting an existing hardware workaround.

**9.4 Record:** The technical evidence supports taking the upstream
change verbatim for the checked-out v7.3.6 tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked `HEAD`, the version tag, and Makefile. Located the exact
candidate with path-limited Git searches. Read its full message, author,
commit metadata, and trailers. |
| 2 | Inspected the complete diff, file list, numstat, USB match macro,
profile flags, and endpoint guard. A descriptor-to-table comparison
verified that the added entries are exactly `05ac:1903` interfaces 0 and
2 and precede the generic match. |
| 3 | Blamed the endpoint guard, Apple profile, and adjacent IDs. Read
the original driver and three Apple commits. Checked release-tag and
local ancestry with `git merge-base --is-ancestor`. Searched the file
and author histories and checked `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. Intermittent HTTP 503 responses
interrupted the first revision lookup. A retry identified v2. Direct
lore fetches were unavailable, so I verified both revisions, review
comments, recipients, and the hardware report through archived copies of
the original mail. Web and `lei` stable-list searches established no
separate stable-specific discussion. [V1 thread](https://lore.landau.one
/lkml/aee715a0295e51cf132e8897459ebb19@tipi-net.de/T/) · [V2
thread](https://lore-kernel.gnuweeb.org/linux-
usb/179323440682.1500896.2425926317481165612.git-patchwork-
notify@kernel.org/T/) |
| 5 | Semcode was unavailable. Used source searches and direct reads to
trace USB enumeration, ID lookup, bind dispatch, endpoint validation,
error propagation, and netdev registration. Compared the neighboring
Apple entries. |
| 6 | Compared local and upstream-parent blob IDs, searched local driver
IDs and history for an equivalent fix, and ran `git diff --check` and
`git apply --check --index`. Both checks passed. The driver file was
left untouched. |
| 7 | Checked the USB CDC and networking maintainer entries and read the
20 most recent local USB-network-driver commits. |
| 8 | Checked Kconfig, the module build rule, USB probe authorization,
and local errno definitions. Compared the local failure and registration
paths with the author’s reported logs. The numeric discrepancy remains
unverified. |
| 9 | Checked the six criteria against the local stable rules and the
evidence above. Verification here was source analysis and a patch-
application dry run. I did not perform a local kernel build, hardware
test, or traffic test. |

**YES**

 drivers/net/usb/cdc_ncm.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/usb/cdc_ncm.c b/drivers/net/usb/cdc_ncm.c
index 3c6ac561fe863..e92dc7f011ea7 100644
--- a/drivers/net/usb/cdc_ncm.c
+++ b/drivers/net/usb/cdc_ncm.c
@@ -2022,6 +2022,12 @@ static const struct usb_device_id cdc_devs[] = {
 	{ USB_DEVICE_INTERFACE_NUMBER(0x05ac, 0x1902, 2),
 		.driver_info = (unsigned long)&apple_private_interface_info,
 	},
+	{ USB_DEVICE_INTERFACE_NUMBER(0x05ac, 0x1903, 0),
+		.driver_info = (unsigned long)&apple_private_interface_info,
+	},
+	{ USB_DEVICE_INTERFACE_NUMBER(0x05ac, 0x1903, 2),
+		.driver_info = (unsigned long)&apple_private_interface_info,
+	},
 	{ USB_DEVICE_INTERFACE_NUMBER(0x05ac, 0x1905, 0),
 		.driver_info = (unsigned long)&apple_private_interface_info,
 	},
-- 
2.53.0

