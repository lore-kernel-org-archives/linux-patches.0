Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379461;
	b=14zfS9olf7uBgfSxZ4tFezjMGRMs2fE05L6OnmTKeYCjBwjAsHNmjjC422CjTRurWZil
	 fB/BuHGZ+cjPNhYrGFxOJJUkxOAASUASLkjm2fAIPYFKhOQHYPDAhrmjO3D9x/Sa8yUrc
	 lMxsqVjEhzDe1rmnWtLZMmtFweYJ6+yZV857ffskXWaAdBf5rnG3MvzxgN17lYG55yEND
	 RNZRrabCrAbWqmbpr1fIMcY0p9UOVqt+HkplpY4mm4BG/cG55IWPS6FZIC3drw7cqmeLk
	 W2kuq8eJbXRA7xhkWYHk10u70JmF/hbBDJPLmvUUBL69GMnY63Y9yhtKlANBrHEJtFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379461;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H4G7hKS6H70g4jkJMeGYNO0LiHQCawgPVFUNnQEWlmM=;
	b=ZOR6EfC4IS3DlQNVLDIvLIkD4/Pd9C+e446Irib3Fidk4oYO27cmgxfAXublEczMERiw
	 /46XyHnxvUvPr5TRs4fnPkfOY2mVnmOIQUBte4SvMRfcDck6jlz6JBDAefGnMpwdG572J
	 SHk8zO8mTJH5AuT4RgUXIrMa3iIuIo54ctHXzHXwGcjqmMNKPFQBVdOIxXpoB4mqkhna3
	 S7V+W7WrmTgEH0nvi7RA5jXV389CDL9H8q0P43cbRXSabvZ5FLbFkd/QrFYAbmLTSJePC
	 rQ6cwJmHwMTdMJtwC0ZQUBtz5WBrQV0ldId4M/XCpNL8l0djVl5SKxQ/zvyaY2Tyh9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=to6aR8y+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7D2606A322;
	Fri,  4 Dec 2026 10:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=to6aR8y+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 581061F000CE;
	Fri,  4 Dec 2026 10:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379461;
	bh=H4G7hKS6H70g4jkJMeGYNO0LiHQCawgPVFUNnQEWlmM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=to6aR8y+vYFLrtTFywAY3nT4WQzUsTLQMDhahahT+/1bnRZ1iD7mEYSKnkQdl6YBS
	 DC4/35m+AdkB4WhNA9YB5ImqIxzWJRLEEojC7SjyFNcWyQQpGOMg/RSwHiIffHsAja
	 7ycoX7qSYxOKJf6vMEzBwG9rXhlRRl65x4GcIkpM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Davison <andy@dvsn.net>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 020/555] ALSA: hda: Fix [codec] ID matching in patch files for IDs with bit 31 set
Date: Fri,  4 Dec 2026 19:01:03 +0900
Message-ID: <20261204100604.976013570@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Andrew Davison <andy@dvsn.net>

[ Upstream commit fda103c1432f344e1cd548f346d157b1e67ee7c5 ]

parse_codec_mode() reads the vendor and subsystem IDs of a patch file's
[codec] line into an int, and skips the check when the value is zero or
negative, as documented. An ID with bit 31 set, such as SigmaTel's
0x8384xxxx or Intel's 0x8086xxxx, comes out negative, so it is taken as
a wildcard and the section is applied to every codec instead of the one
it names.

This was seen on an OpenPeak OpenFrame 2 with an IDT 92HD75B2X5
(0x111d7608). A patch file written for the STAC9202 (0x83847632) in the
related OpenFrame 1 was applied to it, swapping the headphone and
speaker pin configurations, so auto-mute never muted the speaker.

Read the IDs as long long, so real IDs are compared exactly. Values
written as negative numbers (e.g. -1) still act as wildcards, as
documented; a hex value such as 0xffffffff is now compared as written.

Tested on 6.18.60 on an OpenFrame 2, with a rebuilt snd-hda-codec and
the STAC9202 patch file: user_pin_configs stays empty for the IDT codec,
and the headphone and line-out pins are assigned as the BIOS sets them.
Not tested on a STAC9202 itself.

The bug was tracked down and this fix written with an AI coding
assistant (Claude Code, Claude Opus 5.5), which also ran the tests
above. I have reviewed the change and the tests.

Fixes: ef940b0403d4 ("ALSA: hda - Allow patching with any vendor/subsystem ids")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Davison <andy@dvsn.net>
Link: https://patch.msgid.link/20261106175518.18629-1-andy@dvsn.net
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/pci/hda/hda_sysfs.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/sound/pci/hda/hda_sysfs.c b/sound/pci/hda/hda_sysfs.c
index c6081f3c1ccd8..47b29e163ac0c 100644
--- a/sound/pci/hda/hda_sysfs.c
+++ b/sound/pci/hda/hda_sysfs.c
@@ -520,11 +520,12 @@ static inline int strmatch(const char *a, const char *b)
 static void parse_codec_mode(char *buf, struct hda_bus *bus,
 			     struct hda_codec **codecp)
 {
-	int vendorid, subid, caddr;
+	long long vendorid, subid;
+	int caddr;
 	struct hda_codec *codec;
 
 	*codecp = NULL;
-	if (sscanf(buf, "%i %i %i", &vendorid, &subid, &caddr) == 3) {
+	if (sscanf(buf, "%lli %lli %i", &vendorid, &subid, &caddr) == 3) {
 		list_for_each_codec(codec, bus) {
 			if ((vendorid <= 0 || codec->core.vendor_id == vendorid) &&
 			    (subid <= 0 || codec->core.subsystem_id == subid) &&
-- 
2.53.0



