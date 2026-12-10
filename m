Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910524;
	b=JrbMX6zS7F090oUYt/2hMKcVWG0z+6VeiniMG9yiL3vq+tHwsljxPh9uwvh+vZPtS/7p
	 1G37vPiIDHFXNj/dnRxUgHJFgYanCgOv/P88B+qR2cahBex3f2h8KT9uA/MdBRK7wYEkt
	 OF8YxVlUihm/IKGERkb6kBOq+l+bjNZdPoWTydV1S/gCrT07eC2srK3V06iUNWtRmTKut
	 fQzTiUvtOl8XiiQiAPurKc1gvqio4oNULNTR/XCQTGxNbkYEqq3hV+k2Da1r36wrU3Fw4
	 0zhjslR2IJuWWXhWmKEQggcvyT+T5lgWr4mMPKTmlbTSPC98WIV4Ivkhmwn+sV3qCJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910524;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WoVyU86jgjZOHjn62ZqvJhU1rkKXVQOW9NPLxf6350o=;
	b=oCNM07TkPhWR7d0LppByt5/BOmiwsENILGp7rPjFSOvIe1gQQP6YyQG31hZS33Ol4jAy
	 Wui6j65Rd2L8RKe0bRVOzI26C9yX9f8Q4eeeUzNaQPd8qwVKjix88HYtOCWc8P+NUKhMV
	 xguQK+JXqZqLVDiSPb2PmLaHSBhUPeYuUqJibekq8em8jQhCQnKuxjEmYN9Wv3OqSsicN
	 6D3xCTvqrTvFq4Cs8b+wOD18JKRlyMroGic8IFLWZAbvoJR7xrP6kGGKy1Q9MQc68Rqne
	 ppdesyVooyS55WZaqU2qlpp1EonZpcNqge6gBDjmg6fnUHRMPlOY9PGoISnDqYuL9yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rbLFlGfl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91DEF606A329;
	Thu, 10 Dec 2026 13:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rbLFlGfl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E53EE1F00A11;
	Thu, 10 Dec 2026 13:48:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910524;
	bh=WoVyU86jgjZOHjn62ZqvJhU1rkKXVQOW9NPLxf6350o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rbLFlGflGa4Y6XY3xfbNrKZlTFEs/C2rlv40KfEhlyFceEVfnEPx3eVctYTi+d7lu
	 Be/j2o2hcUe6fzJxaQjPpFAFqypsXRoO2xVZrF0/fXqq2aeuwp0/TnOwemT2rD6PXQ
	 ngjmMvuuGFlzzbDm8/NssPMTC0J4TuPoHah0Q0ck=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH 7.3 143/509] ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX D8WGKG
Date: Thu, 10 Dec 2026 14:34:50 +0100
Message-ID: <20261210134027.159111241@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>

commit 6112677a4669683646ec0a73d8e4919573490e86 upstream.

Add DMI quirk entry for MSI Crosshair A16 HX D8WGKG (MS-15PL) to enable
the internal digital microphone (DMIC) on the AMD Audio Coprocessor.

Cc: stable@vger.kernel.org
Signed-off-by: Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>
Link: https://patch.msgid.link/20261128205832.18165-1-jrodriiguezgmaker@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/soc/amd/yc/acp6x-mach.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -559,6 +559,13 @@ static const struct dmi_system_id yc_acp
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Micro-Star International Co., Ltd."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Crosshair A16 HX D8WGKG"),
+		}
+	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
 			DMI_MATCH(DMI_BOARD_VENDOR, "Micro-Star International Co., Ltd."),
 			DMI_MATCH(DMI_PRODUCT_NAME, "Raider A18 HX A7VHG"),
 		}


