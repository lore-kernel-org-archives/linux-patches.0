Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442232;
	b=pVWHb9sshqo4CZkXic07NnSYE7ImdbSAYNjn7dcKcq4VlpHWhrkvUxxVgOvU3oWAhnKX
	 svskTSpn159maf0wZJIzObeh8hjKjlZINkEC/wdk+oEENsrxtrpXDXlkPEWDo65UHOP8N
	 yfqIipXENUDFHA9ItJRryg4RptDcwZXZg6lV33mMbifnD9id3su3N38d+CC24bJpTlXEE
	 9irLOuT+dme/NlS+4/1jKyPhqPKoIK7csseEk8dn5Fg25dZNsyHaTxqQub24qxwIqjXFa
	 yJrvLCn8ekYRGBJhlnxekKLOd2sul07+aN9g2w/rbYdC4SXievyWqPJetBgdPp4I78A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442232;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dYMkYrg5aCnqoAQvmfNRKaN9LtEFhBlkEo1pcwgkJOQ=;
	b=ovk5K/S7YC/7xgJuA/tUwfPt3EZbzqxz4YJLzS4mqw3v9LJ2QOgSXFz8z5b7YRgQMuL4
	 ux8ZVoFtGIp6eyz9M8lHIQDKL1OZwUsUCUew33uV8zlwYGKo9WKmZdPslvFyW9uM1xpTX
	 Xqm0d87abFdBfZkDqCdBU3GvrbX666H7ACTP6EEGY8BWcxJrE29AEdt98az+Rt8K4/cVr
	 XtXh2zxKILALhpkf/8ab/XPpguxIVX0ctwQKzrcgUyO8AWv7fedgYJNB5KUsNvlSSXohc
	 8EsSjETv/ZNPMoE9gv3jdpaR109vOz0rtybk52KQCpzR3lhB9wUUXXwJEP7sGZ8EISA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="0Fm/CLYW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F4B606A31D;
	Wed, 16 Dec 2026 17:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Fm/CLYW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AA3C1F00936;
	Wed, 16 Dec 2026 17:30:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442232;
	bh=dYMkYrg5aCnqoAQvmfNRKaN9LtEFhBlkEo1pcwgkJOQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0Fm/CLYWtJ7nuQO6LHV/yaNd2YWZC8XxNErvLwsmNv4i6EcEOjzbE01XSnowQa5hk
	 BEKW174SJ+SSncz486mqXriEHk88qkKPfcQfMDRZIXPmWLbwtxPPT8oSWxE8o/ZMeb
	 2FUbyMjYx1kzAAT//7Rp0aWMVtnmHETERine9T1E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tristan Madani <tristan@talencesecurity.com>,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.12 706/747] wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary
Date: Wed, 16 Dec 2026 15:52:56 +0100
Message-ID: <20261216145324.290944995@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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


