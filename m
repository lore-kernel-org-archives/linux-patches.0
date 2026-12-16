Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443315;
	b=3htlbtV1ZKd8f3aYAkZbyn5FWOkNZ9i/sVmtXTSbL3n6tK/YOj22yyE1x+o9dDw7Ryuk
	 +rH2hggEih2i/Fr7tA1L59I1Z+oAPFO5MMHJ7YjRzS2dL5rK8Ccn/P3rS4VNW+uSa0ZCc
	 NCD7Tw/eFBM1OD2pxqywpWvJM/gBnbcd7/vpuAa3wnDNS3Imi0A3DbxLdVQoMijVFoOOL
	 w1QaiLFi5FntqLpdzSQifkTbKzutAr8uGbiMxwbuAg6SIA8m11sU9QZm/n9CRqxmM23v/
	 Tk5ynbDQ2t9DbwtJdMYIiQlKoNnY+c/MFubGIl27tpLdwshWUIQaJXW71fs1zgukIKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443315;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uq3I5N6r7mQP+HFrUPdqpjO42HD8Ix+WYor06CBpwsE=;
	b=Lv82T+g8ijjdCIvjejjtzFA0X2Bn9LLlkJx55nu/8euvW9atjFgyVLQnIOIsqvUnLr40
	 sAYbETIHkK8qPNgEp/x3MVgJW93T/RgnAVBLeAjqbz0xwKXzRgONqckcArjx/xSfoixRk
	 WjMgV3YnRJKQ8jQPIUruY3c2XzoFHTHbqz6xsyai187qIvtRAVk8Ogf018Lc700irPi5u
	 wjPFcLC0cUEneEgXw/McktKMgPvQBDWQe01TmD8CQmYl8yV5OwYI/W7DBJWmIg2wTWkVl
	 APNbgVr5r/BKXbgBQfPuHNVlefzx4HocwJWCnkr/ppyvaPEuiTUUdNvUU9jfRo0AbtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fZiNQCkK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC8A606A31D;
	Wed, 16 Dec 2026 17:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fZiNQCkK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CA581F00936;
	Wed, 16 Dec 2026 17:48:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443315;
	bh=uq3I5N6r7mQP+HFrUPdqpjO42HD8Ix+WYor06CBpwsE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fZiNQCkKe+S4SQtI78IVSodFIgLDdwZwQ8GMCyQQ+JSK9KGcVxiDsGFa/UDYUH5Lp
	 W6JyMV51KRqErJaOoSXsGT5Hn4ScKuGU53modUVoW/9zEUOD2hkcKimX84HAg+eJau
	 hf7/LvrfwXifNPUUUsm9vyDMAByUwPP5azzovOvQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>
Subject: [PATCH 6.6 342/631] efi/zboot: arm64: Add missing barrier after cache maintenance
Date: Wed, 16 Dec 2026 15:48:38 +0100
Message-ID: <20261216145303.199225805@linuxfoundation.org>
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

From: Ard Biesheuvel <ardb@kernel.org>

commit aa0d120a62da911101a4c2e266bd5adc1368064c upstream.

Prevent the I-cache from fetching stale data by issuing a barrier after
the data cache maintenance completes but before performing the I-cache
maintenance.

Cc: <stable@vger.kernel.org>
Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/firmware/efi/libstub/arm64.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/firmware/efi/libstub/arm64.c
+++ b/drivers/firmware/efi/libstub/arm64.c
@@ -110,6 +110,7 @@ void efi_cache_sync_image(unsigned long
 		} while (size >= lsize);
 	}
 
+	dsb(ish);
 	asm("ic ialluis");
 	dsb(ish);
 	isb();


