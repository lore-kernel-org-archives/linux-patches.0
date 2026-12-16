Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439777;
	b=pk0aGYTTQvGKGedWa6vAa6/7uSijM0uZEaygIbI3r16aSImP8yYB/bkCt4e92GM1r4/0
	 NcELyUJIombRQ9rvYO/RGJvAZDPcm7Z7e3hMgEMpx+VJ8/j1eKImVKwprS0HggemRGy0Y
	 fQTZrGmQPwweVSqqvDiu39bIWCyTS5C6hCbjfUItFbqNFroloe2g4BL1JH5Bvuf+kIrsB
	 1WCu9GI6LJ7f/R/CdFQxZfcIUclA/SYKEQ0ta7JLmI8n8yRaCAK5xiOh0O3FIeW9Jm/i6
	 eCiz5wDeas+4k9l8PzE7Ab0PgdOwWpG1Exe+5qyP0t7Jeu6vTwp+0/XAJUu+CGn/Bgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439777;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yymmoTzhWOlMmyid1eJ0pc1pokRE/NETYnWiv+zzdX4=;
	b=P8hCuUHyqP+gEt3AAg18VpJ2yNreX3xW5o0MnQIS04OiJ2j3iMLJmjvFqxtWvnmJltq3
	 In0o/rLO71ECln2KnXyFHdlhyOsER4OOOoTKM/BOnmMeh56/3M1fT1A0BXSDoXqmyQEkr
	 5b9Ej/CBDx68pV6Veek2/kTfgAe5zAAwM1w5HR4TK80kDCllfCy7bkObd4xdXw7AmhJSF
	 TDwYpU2evrkfI8qn65a3r0aYBHU453ZgA1y6nlwPMgxiUEwTqYmOkMFdsbuDIcQbWiIFp
	 ZVmGqcVZ6i5cnsBKQF+Iqq3Lt7U0+ZwYE+jHIndetmahNEQ5GkCTKGlV13I4GBVNNEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=khzV+UiI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25229606A320;
	Wed, 16 Dec 2026 16:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=khzV+UiI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 799B81F00936;
	Wed, 16 Dec 2026 16:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439777;
	bh=yymmoTzhWOlMmyid1eJ0pc1pokRE/NETYnWiv+zzdX4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=khzV+UiIZaKQtOQ3REzJ41DPyltLcZMmvAERPeLqNDdG1cDZq4H+vNtGRBiUm8jRE
	 GzJ2N/hJk7m9E0SnrL+Laibv3Gtz0hAIc5rd/Fb1jW9VfS2bI3utgIT2FNRu2jckPM
	 CNaZBP0g0ZmARd0deFaoGVjTTW/nToiAgRxGztQc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tristan Madani <tristan@talencesecurity.com>,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.18 817/986] wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary
Date: Wed, 16 Dec 2026 15:51:16 +0100
Message-ID: <20261216145348.505038184@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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


