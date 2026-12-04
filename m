Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388083;
	b=JyJhdT2Q6sOhcd81bTU1WhM8pd9RCItsE1AYXi/6RePVa8j8aygEqye8HvQWgtG+RoO2
	 2BpsQgSbIyo7xuwouXthS2bkIys4FjAAAaHfcV7obC3wjmrRfuCfyX71HOmw/+3C7nIyy
	 m9cNFQBIR+2+67qAN37U7E8WsKO1nms7NTeW4V5TcYHRXfAWdeTs4srgVMnqJ1FCRdLdx
	 idSIrw+YSwJ54+x3DGbFNAy/sDPLq50d1dLH30Sh/c4Hn3uI1iHFrhcMMSLytiiDZvfBK
	 ngd/HfOew46D5PpiBI8HKS2eKwiwtd0JYkqSlz2zplMqqV62YZNRmLKMJHyqta5zWRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388083;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5dulfVdH2boNROTYqb2RTeLWwiffwmkSDNljT9enMAA=;
	b=kaIvhDak5hMrFf0+DIRjrUlsKhmdwkCa+IkOrX5rvvVQ05hotAAHB7o5cbfqBOUi0Gjq
	 U91g1hsbenxCeQqn06QvT5Kl2kRnlNENDLspQ4Hq9WghpHNYPQ5/ppduajjsVwYuBxitc
	 FBdbpQ0oOfwE0p71vUuGrB1EgTAYldxRvX/X2vZFTnxxPTXGKnnWDAoBbJbUeXHmtme7v
	 NMQ8EgRE+kj5NAXVjFMDuu4JlpD5DTyaV8t+ghB73Ru3Gw2WZaEFDppRhR7broOShCWv+
	 eEPpz5yzoUOb69LUHTpbTOnNLtGoR38Sihw9qnkOU0Grrlk/fvNp3Fsn9Bd2uucE1vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ia2PPM/V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9744A606A32C;
	Fri,  4 Dec 2026 12:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ia2PPM/V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C35B11F00897;
	Fri,  4 Dec 2026 12:41:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388083;
	bh=5dulfVdH2boNROTYqb2RTeLWwiffwmkSDNljT9enMAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ia2PPM/VyVYC3sjkc6gd8clgtNuwerCirwNKHCDxtqtrUuTaP385dHUcVp3Y9i5fO
	 crr1ELGQsBcBdTgQMxj/2Z786b0VJCfQ3ZfPxdKybxskOW7WhN9mwwpliu/zriWeFv
	 YnDLOBzYuvi1FKiR8Z/rQaeK8Hfoyaq0bWV0F2aE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Igor Velkov <iav@iav.lv>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.1 0477/1059] mmc: meson-gx: name the limit of the CMD_CFG timeout field
Date: Fri,  4 Dec 2026 19:00:08 +0900
Message-ID: <20261204100656.606073683@linuxfoundation.org>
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

From: Igor Velkov <iav@iav.lv>

commit e1644210d15f7f8adbe6315199b4b73bead63a2c upstream.

The data timeout is capped at a literal 32768 ms with a comment next to
it. Give the limit a name beside the other timeout constants.

Fixes: 51c5d8447bd7 ("MMC: meson: initial support for GX platforms")
Cc: stable@vger.kernel.org
Signed-off-by: Igor Velkov <iav@iav.lv>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/host/meson-gx-mmc.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/mmc/host/meson-gx-mmc.c
+++ b/drivers/mmc/host/meson-gx-mmc.c
@@ -125,6 +125,7 @@
 #define SD_EMMC_CFG_RESP_TIMEOUT 256 /* in clock cycles */
 #define SD_EMMC_CMD_TIMEOUT 1024 /* in ms */
 #define SD_EMMC_CMD_TIMEOUT_DATA 4096 /* in ms */
+#define SD_EMMC_CMD_TIMEOUT_MAX 32768 /* in ms, 2^15: limit of CMD_CFG_TIMEOUT_MASK */
 #define SD_EMMC_CFG_CMD_GAP 16 /* in clock cycles */
 #define SD_EMMC_DESC_BUF_LEN PAGE_SIZE
 
@@ -213,7 +214,7 @@ static unsigned int meson_mmc_get_timeou
 
 	timeout = roundup_pow_of_two(timeout);
 
-	return min(timeout, 32768U); /* max. 2^15 ms */
+	return min_t(unsigned int, timeout, SD_EMMC_CMD_TIMEOUT_MAX);
 }
 
 /* For R1b the controller waits for busy to be released within this timeout. */


