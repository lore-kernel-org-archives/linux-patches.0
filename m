Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444045;
	b=oJbbgT525Nqlt1NSCGvpgCJ86W+lqVq79xbMxfU77Q2bmD6TiZDIVM6WV0n7Pp3zoyy9
	 AvoeLpL6moK2tvk8wa933HPuflzjgcOqdfvhOYZJaOWTGuLCbqYW2RLCAYRIZBbDxuLUI
	 KQF1j73J/P/f7QpnCtluqv2sLgvDd/iU0Z2CduuSkPADr/f0STom5dLmb0R5EF5fgzUBl
	 QQeC+ctKJPVXCSe3+2IahSZQnf2m7VGnmVnwEKvyL1eFCx36vNOi4K04R1g00QKy939ZR
	 qUb6Db4f2cXtBvesH8Xw2TFIrXEJoXO1uHp5Z6xi/bG11EHBfTdiOW+qiCWiNtruKHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444045;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xueuxaq4r/jf5rvjEQa2LkwUktiVgUhPWuEMdS/B++E=;
	b=BjwWOKhMRoLTHaAlXssESwLWDYdkv3W1KfkxqnLRWq3KqGQTWh0zuEA5/KeNpQAf/bhV
	 etdUB0tbZbI+VuzTG0LRCHPdVrIuocupQXXqEGRa57mZTpRgWtnLesBnXY8VRycUqzQQZ
	 qukmWVu6CB3TcVuMHMgG7620vk13odWQHgvQmSVCh4YtVydv4946xZE4OK6fWFqHmcD7z
	 kVaF0nNYB1P4/0aCSyD2nz1iFThObLxWVSY2EcBztPicQjwbH4dM8AWeu09s0uKZ7QxaZ
	 8hYwxHUJ1pH12vCcJYdo4NCauLihLIbzSBKub7w91bobllScjM5+lLRNTp630gM+Zuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iVtaAxae;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B810606A334;
	Wed, 16 Dec 2026 18:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iVtaAxae
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B063A1F00936;
	Wed, 16 Dec 2026 18:00:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444045;
	bh=Xueuxaq4r/jf5rvjEQa2LkwUktiVgUhPWuEMdS/B++E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iVtaAxaergGkoxgVJAF6c6BHgZAln0dye+UyBbRQ/iO22RniyCFz2Iw7lZgaDoo82
	 f/W5x/zXiL8UoOEn7Ne8Nlzsak96IAYbTKXMsgMk/CUf4VVkP4186mkaNRJtalMB+B
	 G7PAuqRcknHTi8zQMGs38CepAmMFGN/9s+Z68Z8o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tristan Madani <tristan@talencesecurity.com>,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.6 601/631] wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary
Date: Wed, 16 Dec 2026 15:52:57 +0100
Message-ID: <20261216145310.215710917@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


