Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873579;
	b=xWTtOP5yjvgOelN2t33zAIJpu1Nl2omukD1eRDVsd/IHkCU45LI+0CWgzaph58AWqElh
	 FSkDrY1MdnGqgCmQooMvdZxUpgxcP2B9MBO6igULhJZTS7yztP3mZ7nBmlWO6NEPj4dY7
	 R83eInEkSoVenyomVo7whHzirwOGrZsAVdOxP1lgAa5b9tq2MfQSJlAWiLi63rHAOav6e
	 4JuuOwTQ5L7ERLhImJfDdmawm8x2bQjwWxxueZUL9sK3S6DA4RJVUYMX2NY0Fk/NrELqq
	 gnt/knRRAqo0InydKJn4ZuYnXl/UlgBRFEr3u//m+QkBElyImBxcHIXE8IX1L13PMjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873579;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=Lu9OgbpKx2B+YxFSPvvT0cVVrmwpY3OXeoqyavzrrbA=;
	b=kZ4/mZiFMrpwv4gs/IkxBy2anBBwnpgTGt54wRMxI74KOIT2lgBW/p9lPRt/9D9AV1fl
	 pWC8O+CHNGlzG/BruEddgZxJkgPu7u8nBpRTTV4dS+JaVOuxQwjlljJzV31WCwLykbBAi
	 IfFYlGCkXmqzvfwxFTV8lUyQ0Ft78YmTq5jYr+C1t2s+0gkqUISvU70kYf+9Zl8V9A6+e
	 g7nIXEHTmUfpSn1fbRTDYvDChdSqh9XjcUOu5JYPWjxWl/eQAcOpUggsgP84uvPwNXPCI
	 hnfH7UnNouSt41lxwkmlw2QJ9Gi38WTMDa13P4+l7iI/CqfsO4GXXqh3Gd0Kiv/dAXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+Bb3mLr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D204A6093171;
	Mon, 21 Dec 2026 17:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+Bb3mLr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B5821F008B5;
	Mon, 21 Dec 2026 17:19:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873579;
	bh=Lu9OgbpKx2B+YxFSPvvT0cVVrmwpY3OXeoqyavzrrbA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j+Bb3mLrolcpBVhJcJlBSOK60Zll+b4Jt+YfXowOsCf+g4Chbvb5UNDIgbEXR5Pfb
	 zdaGVnkznYnov0pGZY+qAmwW6j2xlI3FuuSH4sZE1OnEabzEoBZJzN2zBVTNymHGHa
	 JTyPvxfRJ4PKdmca0JmUseexi8xNA0teSjcOz7mFCHkV4EjTIXvf9ResFVrhEmPEOs
	 0dnfSGk+i74d3T4NklpntRKq2HVTJjxA2VaqvMYIYcMQjdQl4GkgFb+nEzF9eezx81
	 haVbdfYCyqVWzBBGfGDpml9jYYbqCIZRKh/UvGJ2RUfJKmsbPMX6v/vTJlG9GF9ot3
	 TkjktVOM8ygBw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Aaron Erhardt <aer@tuxedocomputers.com>,
	Werner Sembach <wse@tuxedocomputers.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] platform/x86/tuxedo: Set HID report ID on success
Date: Mon, 21 Dec 2026 11:52:00 -0500
Message-ID: <20261221171316.1184659-205-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Aaron Erhardt <aer@tuxedocomputers.com>

[ Upstream commit b6bdd22c3b92abe6f192ab533b843b52346a7640 ]

While not strictly necessary due to the synchronous handling of HID
requests, it is better to set the ID of the HID report before
returning the buffer. This also better complies with the HID spec and
avoids problems with userspace tools expecting a report ID.

Reviewed-by: Werner Sembach <wse@tuxedocomputers.com>
Signed-off-by: Aaron Erhardt <aer@tuxedocomputers.com>
Link: https://patch.msgid.link/20261007080202.81694-3-aer@tuxedocomputers.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I'm leaving `/tmp/tux-dig/v1.mbox` and `v2.mbox` in place because I
didn't create them. My two scratch files are removed.

## Phase 1: Commit message forensics

**Step 1.1, subject.** Record: subsystem is `platform/x86/tuxedo`
(TUXEDO NB04 virtual HID LampArray driver). The verb is "Set", for
setting `buf[0]` to the report ID on a successful HID raw request.

**Step 1.2, tags.** Record:
- Reviewed-by: Werner Sembach, who wrote the driver.
- Reviewed-by and Signed-off-by: Ilpo Järvinen, the platform/x86
  maintainer.
- Signed-off-by: Aaron Erhardt, the author and now the TUXEDO maintainer
  (f179daadefce0).
- Link: patch.msgid.link/20261007080202.81694-3, which is patch 3 of the
  series.
- There is no Fixes:, Reported-by:, or Cc: stable tag.

**Step 1.3, body.** Record: the author says the change is "not strictly
necessary due to the synchronous handling", but that it follows the HID
spec better and "avoids problems with userspace tools expecting a report
ID". The v4 cover letter adds that new userspace tooling and a WIP
generic LampArray driver "uncover[ed] some problems". The author
describes the symptom (userspace tools get the wrong report ID) but not
the mechanism.

**Step 1.4, hidden fix?** Record: yes. Phase 2 shows that the "not
strictly necessary" framing is wrong for the hidraw path.

## Phase 2: Diff analysis

**Step 2.1.** Record: one file, about +22/−9 lines, in one function,
`tux_ll_raw_request()`. It is a surgical change.

**Step 2.2.** Record: every `return handle_X(...)` becomes `ret =
handle_X(...); break;`, and the function ends with `if (ret > 0) buf[0]
= reportnum; return ret;`. Every path that returned early with -EINVAL
still does. If no report ID matches, the function still returns -EINVAL.
The only behavioral change is that `buf[0]` is written on success.

**Step 2.3, bug mechanism.** Record: category is uninitialized data plus
a broken documented ABI. I checked `hidraw_get_report()`
(drivers/hid/hidraw.c:227-250) in this tree:
- It allocates the buffer with `kmalloc(count)`, which does not zero it.
- It reads the report number into a local variable only, so `buf[0]` is
  never filled.
- It calls `__hid_hw_raw_request()`, which goes straight to
  `tux_ll_raw_request()`.
- It then does `copy_to_user(buffer, buf, len)`.

The two GET handlers, `handle_lamp_array_attributes_report` and
`handle_lamp_attributes_response_report`, fill every field of their
`__packed` structs except `report_id`, which is declared `const u8` and
never written. So HIDIOCGFEATURE returns:
- one byte of uninitialized kernel heap in byte 0 (a 1-byte infoleak,
  the kind KMSAN reports as kernel-infoleak), and
- the wrong report ID, where 0x01 or 0x03 was expected.

`Documentation/hid/hidraw.rst:127` says "The returned report buffer will
contain the report number in the first byte". `usbhid_get_raw_report()`
honors that with `buf[0] = report_number`.

**Step 2.4, fix quality.** Record: obviously correct. Every handler
returns either `sizeof(*rep)` (>0) or a negative errno, so the `ret > 0`
check is exact. On SET requests `buf[0]` already holds `reportnum`,
because hidraw takes the report number from `buf[0]`, so the write
changes nothing there. No locking or API change is involved. Regression
risk is close to nil.

## Phase 3: Git history

**Step 3.1, blame.** Record: all 49 lines of `tux_ll_raw_request` come
from cfd84b3f419bf, "Add virtual LampArray for TUXEDO NB04 devices",
which is in v6.16 (`platform-drivers-x86-v6.16-1~36`). That code is in
this tree.

**Step 3.2, Fixes: tag.** Record: none on this patch. The bug dates to
cfd84b3f419bf, which is present here.

**Step 3.3, file history.** Record: the local tree carries only three
tuxedo commits: cfd84b3f419bf, 9f080c9f2099b, and 8c3b84ec05456. The
last is the stable backport of patch 5/6 from this same series.
Mainline's series is 7a267229b0bc1 (drvdata), b6bdd22c3b92a (this
patch), ef6ff9aebf5b8 (intensity), 5c9c54dfa28c9 (LED map), and
bb47fafd94656 (docs).

**Step 3.4, author.** Record: Aaron Erhardt works at TUXEDO, and the
series makes him a maintainer of TUXEDO DRIVERS.

**Step 3.5, dependencies.** Record: `git apply --check` of the upstream
patch against v7.3.6 succeeds without 7a267229b0bc1. The patch is
standalone.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig` matched v4 2/6 (20260928085448.9024-3),
and the series history shows v1, v2, v4, then the applied v5 (the
2026-10-07 Link). The changelog was v2 (single thread), v3 (better
commit messages), v4 (Fixes tag added on 4/6). Nobody objected to or
NAKed this patch. The only review discussion in the thread was Ilpo's
note on Fixes-tag formatting and carrying review tags for patch 4/6.

**Step 4.2.** Record: the patch went to Hans de Goede, Ilpo Järvinen,
and platform-driver-x86@. Ilpo applied it with his Reviewed-by.

**Step 4.3.** Record: there is no separate bug report. The cover letter
says userspace tooling exposed the problems.

**Step 4.4.** Record: this is part of a 6-patch series. Only the LED-map
patch had Cc: stable, and it is already in this tree. This patch does
not depend on the others.

**Step 4.5.** Record: a lore search returned only stable release-
announcement hits I couldn't confirm, and a second query timed out.
Stable-list discussion is UNVERIFIED.

## Phase 5: Semantic analysis

**Step 5.1.** Record: `tux_ll_raw_request()` is the only function
changed.

**Step 5.2.** Record: it is called only through
`hid_ll_driver.raw_request` (`__hid_hw_raw_request`). In practice that
means hidraw's HIDIOCGFEATURE and HIDIOCSFEATURE.

**Step 5.3.** Record: it calls the six `handle_lamp_*` handlers and
nothing else.

**Step 5.4.** Record: the call chain is `ioctl(HIDIOCGFEATURE)` →
`hidraw_get_report` → `__hid_hw_raw_request` → `tux_ll_raw_request` →
`copy_to_user`. Any process that can open `/dev/hidraw*` can trigger it:
root by default, or users granted uaccess by RGB-tool udev rules.

**Step 5.5.** Record: usbhid and i2c-hid already write the report ID
into byte 0. This driver was the outlier.

## Phase 6: Local tree

**Step 6.1.** Record: this tree is v7.3.6, and the code that leaves
`buf[0]` unset is present at wmi_ab.c:766-814.

**Step 6.2.** Record: the patch applies cleanly (verified).

**Step 6.3.** Record: no other fix for this is in the tree.

## Phase 7: Subsystem

**Step 7.1.** Record: platform/x86 driver for TUXEDO Sirius 16 (NB04)
laptops. Criticality is PERIPHERAL.

**Step 7.2.** Record: the driver is young, about three releases old, and
only now getting fixes from its vendor.

## Phase 8: Impact and risk

- **Who is affected (8.1):** owners of TUXEDO NB04 laptops who use
  userspace lighting tools through hidraw.
- **Trigger (8.2):** every GET_FEATURE request. It is deterministic, not
  a race.
- **Failure mode (8.3):** userspace gets a wrong or garbage report ID
  and tools that check it reject the report, which is a functional bug.
  On top of that, one uninitialized heap byte leaks to a privileged or
  uaccess user. Severity is MEDIUM, as a functional break of the
  documented ABI plus a minor infoleak.
- **Benefit/risk (8.4):** benefit is moderate, risk is very low
  (mechanical, about 20 lines, one driver).

## Phase 9: Synthesis

**For backporting:**
- It fixes a real violation of the documented hidraw ABI, and the
  vendor's own tooling ran into it.
- It closes a 1-byte uninitialized-memory copy to userspace.
- The change is tiny and obviously correct.
- Two people reviewed it, including the maintainer who applied it.
- It applies cleanly to v7.3.6.
- The buggy code (v6.16) is in this tree, and a sibling fix from the
  same series already went into 7.3.y.

**Against backporting:**
- The author called it "not strictly necessary".
- It is peripheral hardware, and the infoleak is a single byte reachable
  only by privileged or uaccess users.

**Stable rules checklist:**
1. Obviously correct: PASS.
2. Real bug: PASS (ABI violation plus uninitialized byte).
3. Important: PASS, marginal (infoleak plus broken userspace
   interaction).
4. Small: PASS.
5. No new features: PASS.
6. Applies: PASS.

**Exception category:** none applies.

## Verification
- [Phase 1] Read the commit message. Its tags are two Reviewed-by, Link,
  and Signed-off-by, with no Fixes: or Reported-by.
- [Phase 2] Read `hidraw_get_report()` at hidraw.c:191-262. It uses
  `kmalloc()`, sends a local report number, and does `copy_to_user` of
  `buf`, so `buf[0]` is never set by the core.
- [Phase 2] Read the GET handlers at wmi_ab.c:475-577. Every field
  except the `const report_id` is written, so the leak is exactly byte
  0.
- [Phase 2] Read Documentation/hid/hidraw.rst:121-129. The returned
  buffer must contain the report number in byte 0. Report IDs are
  0x01-0x06 (wmi_ab.c:24-29).
- [Phase 2] usbhid's `hid-core.c:892` sets `buf[0] = report_number`,
  which matches the ABI.
- [Phase 3] `git blame`: all of `tux_ll_raw_request` comes from
  cfd84b3f419bf (v6.16). `git describe --contains` gives platform-
  drivers-x86-v6.16-1~36.
- [Phase 3] `git log v7.3..origin/master`: the upstream commit is
  b6bdd22c3b92a. 8c3b84ec05456, the backport of series patch
  5c9c54dfa28c9, is already in this tree.
- [Phase 3] `git apply --check` of b6bdd22c3b92a on v7.3.6 succeeds with
  no prerequisites.
- [Phase 4] `b4 dig -a` found revisions v1, v2, and v4, and the applied
  version is v5. `b4 dig -m` saved the thread: no objections to this
  patch, and the only Cc: stable in the series is on the LED-map patch.
- [Phase 5] The function is reached only through `.raw_request`, from
  the hidraw ioctls.
- UNVERIFIED: whether the stable list has discussed this patch (the lore
  query timed out).
- UNVERIFIED: which specific userspace tools broke (the cover letter
  doesn't name them).

**YES**

 drivers/platform/x86/tuxedo/nb04/wmi_ab.c | 26 +++++++++++++++++------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/drivers/platform/x86/tuxedo/nb04/wmi_ab.c b/drivers/platform/x86/tuxedo/nb04/wmi_ab.c
index 38a719381fdc5..5ef5d34789e8c 100644
--- a/drivers/platform/x86/tuxedo/nb04/wmi_ab.c
+++ b/drivers/platform/x86/tuxedo/nb04/wmi_ab.c
@@ -766,6 +766,8 @@ static int handle_lamp_array_control_report(struct hid_device *hdev __always_unu
 static int tux_ll_raw_request(struct hid_device *hdev, u8 reportnum, u8 *buf,
 			      size_t len, unsigned char rtype, int reqtype)
 {
+	int ret = -EINVAL;
+
 	if (rtype != HID_FEATURE_REPORT)
 		return -EINVAL;
 
@@ -775,13 +777,15 @@ static int tux_ll_raw_request(struct hid_device *hdev, u8 reportnum, u8 *buf,
 		case LAMP_ARRAY_ATTRIBUTES_REPORT_ID:
 			if (len != sizeof(struct lamp_array_attributes_report_t))
 				return -EINVAL;
-			return handle_lamp_array_attributes_report(hdev,
+			ret = handle_lamp_array_attributes_report(hdev,
 				(struct lamp_array_attributes_report_t *)buf);
+			break;
 		case LAMP_ATTRIBUTES_RESPONSE_REPORT_ID:
 			if (len != sizeof(struct lamp_attributes_response_report_t))
 				return -EINVAL;
-			return handle_lamp_attributes_response_report(hdev,
+			ret = handle_lamp_attributes_response_report(hdev,
 				(struct lamp_attributes_response_report_t *)buf);
+			break;
 		}
 		break;
 	case HID_REQ_SET_REPORT:
@@ -789,28 +793,36 @@ static int tux_ll_raw_request(struct hid_device *hdev, u8 reportnum, u8 *buf,
 		case LAMP_ATTRIBUTES_REQUEST_REPORT_ID:
 			if (len != sizeof(struct lamp_attributes_request_report_t))
 				return -EINVAL;
-			return handle_lamp_attributes_request_report(hdev,
+			ret = handle_lamp_attributes_request_report(hdev,
 				(struct lamp_attributes_request_report_t *)buf);
+			break;
 		case LAMP_MULTI_UPDATE_REPORT_ID:
 			if (len != sizeof(struct lamp_multi_update_report_t))
 				return -EINVAL;
-			return handle_lamp_multi_update_report(hdev,
+			ret = handle_lamp_multi_update_report(hdev,
 				(struct lamp_multi_update_report_t *)buf);
+			break;
 		case LAMP_RANGE_UPDATE_REPORT_ID:
 			if (len != sizeof(struct lamp_range_update_report_t))
 				return -EINVAL;
-			return handle_lamp_range_update_report(hdev,
+			ret = handle_lamp_range_update_report(hdev,
 				(struct lamp_range_update_report_t *)buf);
+			break;
 		case LAMP_ARRAY_CONTROL_REPORT_ID:
 			if (len != sizeof(struct lamp_array_control_report_t))
 				return -EINVAL;
-			return handle_lamp_array_control_report(hdev,
+			ret = handle_lamp_array_control_report(hdev,
 				(struct lamp_array_control_report_t *)buf);
+			break;
 		}
 		break;
 	}
 
-	return -EINVAL;
+	/* Set report number on success */
+	if (ret > 0)
+		buf[0] = reportnum;
+
+	return ret;
 }
 
 static const struct hid_ll_driver tux_ll_driver = {
-- 
2.53.0

