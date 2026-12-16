Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436179;
	b=R3n47tm2Smd3exdEo8BUAgHXH6UAHElKxpbW732Tzcm3quSLZ5xkntxqby3GOKisz01y
	 VPHedE2CSym7nUp04TzgPET4CtqGlvUqkEv9wxElqKCLQ50d/ApeJpHDjg4NAm2L2oZDO
	 ijf211BNw05na8cdABaBR3vvPnTwx7fCeCguI6EF31/JRLFPr7d66WWsShO5PcM7xjYDc
	 2VIURO9QM0uUvoV7MFAiWdd4TimGHYnUYvVuU/CiwzOPxZWA2U+QqUPnv8RWFw/h/RE/m
	 KurNgKZzNafcWJtw6aSbhu2scC4P/dltYwqqxJtcv53EwiShMcpDTrqYCk/WoXCyZxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436179;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=19wNM6qML7dYAYmPqPA1qli8uu9hiVMxmpSrdGOUTlI=;
	b=c4WstTkrzerfg/0yJGQU5rHZjn4CXMqygOpqPn6PLDIe+vMlDAMTjxIV6dF2hz2cGwiC
	 WveJ73ZQsjNb8WzGmxv48A536wyoylKbQXVWtnPatCOAeta/GbsqgynL5oGCsxos5lW1H
	 ydIsYiDF+zBMfK3EI6PHqBay6oyWjLbuY3pIfQncQxlaPnr+lgCDFehM9PRxEHtzmPY4F
	 zyqDOc8klkduYpws6ogcYy1X7RALIH29sZn/NBuRCJxXuUV1xPOH+SktOM6uct2YnCQkE
	 na6AZF97T0T8ZU+FbH1Mftw9TkelWWTPn39WgJH9O5QhGaxp9+wvu5U1PsSMXo0cbDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0fpl8Jqd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F76F606A31D;
	Wed, 16 Dec 2026 15:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0fpl8Jqd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0E801F00936;
	Wed, 16 Dec 2026 15:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436179;
	bh=19wNM6qML7dYAYmPqPA1qli8uu9hiVMxmpSrdGOUTlI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0fpl8Jqdd6ZUcjxgKz8oQ51csKuve5Z9i0s9XW9kURHEr4xhHWzP4XkoeK0ZD4RW7
	 /3UQW0bmaC5mC9220otvS2UqMmkw+pyJOTkuhnkIOKbQfMRKMHe340P4ECeUNyqRlM
	 YaCSZ/cxYG7YDb+hqhk7y5X1hYe9MA3cGKV1ziCI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tristan Madani <tristan@talencesecurity.com>,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 7.3 0963/1124] wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary
Date: Wed, 16 Dec 2026 15:51:44 +0100
Message-ID: <20261216145406.936960429@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Tristan Madani <tristan@talencesecurity.com>

commit f935e48bd9a6006dca4d755459dc428e14d5ee86 upstream.

brcmf_sdiod_skbuff_write() rounds skb->len up to the next 4-byte
boundary and passes the larger size to sdio_memcpy_toio().  The 1-3
extra bytes come from heap memory past skb->data, leaking stale kernel
data to the wireless device.

Zero-fill the padding before the SDIO write.

Fixes: 8f13c87ccc49 ("brcmfmac: Split brcmf_sdiod_buffrw function up.")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>
Link: https://patch.msgid.link/20261102122311.181075-2-tristmd@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c
@@ -323,6 +323,9 @@ static int brcmf_sdiod_skbuff_write(stru
 	req_sz = skb->len + 3;
 	req_sz &= (uint)~3;
 
+	if (req_sz > skb->len)
+		memset(skb->data + skb->len, 0, req_sz - skb->len);
+
 	err = sdio_memcpy_toio(func, addr, ((u8 *)(skb->data)), req_sz);
 
 	if (err == -ENOMEDIUM)


