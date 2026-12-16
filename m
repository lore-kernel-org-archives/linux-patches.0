Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445621;
	b=ZMbQbERcvlOWVY7WM+WpNQs2dmU8h0Xvh7Lq2XNpuc9ybvFWFbCts/G4cXkXZQ6bY9s7
	 EO8/6bRfp6SR3Tu2sYCUaa+dGbDB0EX20jHX+tMcHGTLoR7hJMifmh8S5sr2MezsmEbtd
	 u/NJqPOAyN05YkvdZubMnkp2fpPvBajOUyZzVLzK+/GM3BOtXhq25BJIQwfwxgsU1RskL
	 TIxe6rY6gsgSfsgoRRK5o7k79YBrIEaE+hPwwAkeUNBqPCJnGqQRkyugBKY0mQg/T6LvX
	 4upJsBgJtSWuiQjZuFkppolheFrtfRvSWudh1tsUd15Cb4BLc4wldyPmG/NDCx1hBFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445621;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XdyJ5megNUfbk22o62R70lnbzZSf/YI2bskuq/QbbMI=;
	b=ouolRu4b6EBm+FKoR5wSATYqcZxdQNRnQPVmgoBEFtUj2CZrQMQzYl5O3sPoGCXzsnru
	 o12LB1yiP3P+UWfMhZuETbfpehpOLD8pf4/CcVQA2ShcBi8bcOoIMSY8IyEL1jIa/rKHq
	 /EkGs1xiGrRqD3LRUEFadGDALJVsW+rF53S/Bzm332XgI4BfQbMP8YTO1ptLsukyULa91
	 W3C8T/1Xoh44LRLg33K04mhlmtpH1VASpL17aitmGboyUdyddeNA446jMRBaB7/TERLwj
	 0UUcH1X2WwH46/dQJE1FMn7MzBgjKdx28CTI9YVrTcDWhGqY5xQj8QfJUtHfA/y0EjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SYrognzs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28790606A31D;
	Wed, 16 Dec 2026 18:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SYrognzs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D3961F00936;
	Wed, 16 Dec 2026 18:26:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445620;
	bh=XdyJ5megNUfbk22o62R70lnbzZSf/YI2bskuq/QbbMI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SYrognzs1m5D79XHjJH+XEUyMmiXbnJSMLKDpRL+8sy5bQufUcc3/rMLXh5XqXo4H
	 bRBCR5Dk0KjnkcUXEizfIbVvwbRzS2dEstzlLk5frGD9hamHu2yJzy9kQ4AhmZT71l
	 cF5s03+ju6QH8Hhz9cgKgXac9r9bi0ZxiBn1BQJE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tristan Madani <tristan@talencesecurity.com>,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.1 524/540] wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary
Date: Wed, 16 Dec 2026 15:53:01 +0100
Message-ID: <20261216145300.658300414@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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


