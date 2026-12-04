Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388626;
	b=MCC/6Dvy/qTDfv1hUUyq4g4o9/c9mbPSfjsg+2t7PYWSySjMIWgy2azizL6qOvU1GI8d
	 YFNMb/JB/6MUbmvbm86IrLf61yazVVC+slGW9+zzmhaB3g7FRxloQw7ARBeH+iNktOB9Q
	 hXDDG4Ee4VR5EV6pozVxQdpTIkt4VcKjmEKjmLfv9ul5FEVnjkparoc8zo+oaWEOhTN6v
	 RpDd6pmwoL9zYxmtMziAcn+eanwFXshgyD6Ab3s5pav/hs2eRjiN7Xn+z4HJvGbwU3VwN
	 jGa3rXlKleoC+jcUYrHRGgIrHrkfAgyU+uinLABrRqI9QVTHPYySKUO3BX4doYwzzlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388626;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zgM9HxcC0iqMOR8zs60NWUi4ZpQt1ZybHj7sYgM6Fz8=;
	b=yKof2jpOAPfrFiEMZ3Pi3LoHp1wDszZSZrzTwSF3NhV1udk2O3BWTgUNpft8Xf2IVeTg
	 VC/a2lHZcUm2sI1khyVHVjlzE2gDdumEPp8XUe2j7+/HCvUT0tQN5hWJl3RgBGQUcVl0e
	 unkFnrcUY+JP0jwVDP98FGXBZUYDTVQ2VC+pV7W3BRGI3td+pVGZCCEe530gT8s+KWSkK
	 RlQ9lLNb5DV8QBjQIwK5nn6us8YoWW8pyBWbXtF12Fwfo4Os4VCKjzdwOlE8M8AIqJeWF
	 UgDD0r7xcpvkaHEEjlDvmsxJ/43WgBlBQ/bAmkUJxguq7fJqmD/uNMvpUosAAfFanXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pIZ+OPwb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1187606A322;
	Fri,  4 Dec 2026 12:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pIZ+OPwb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 571051F00897;
	Fri,  4 Dec 2026 12:50:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388625;
	bh=zgM9HxcC0iqMOR8zs60NWUi4ZpQt1ZybHj7sYgM6Fz8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pIZ+OPwb61JmLvnXerdGPT+S6X+dDKUpyoYCddVpG+tUcRtO/79Rbh9MZeImqZf8P
	 oWSLXThuVGOw/N2nkLIbi5rzc98RLutf58xr/wHaX1QjJBgS2P9Bw5KbTN8+tangM5
	 lf4Wg3iZvoWsLZW59IVpLKMBmxuMx+BCyretflAM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Davison <andy@dvsn.net>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0693/1059] ALSA: hda: Fix [codec] ID matching in patch files for IDs with bit 31 set
Date: Fri,  4 Dec 2026 19:03:44 +0900
Message-ID: <20261204100701.937417008@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index bd3686d60555e..25fe3ac2c0389 100644
--- a/sound/pci/hda/hda_sysfs.c
+++ b/sound/pci/hda/hda_sysfs.c
@@ -522,11 +522,12 @@ static inline int strmatch(const char *a, const char *b)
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



