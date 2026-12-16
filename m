Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435065;
	b=SM5SX34ussi84E340v6klWC3dMZ2PwnXBeDxSIoVouLtNEjoKXsgfrGQ5cAzczdmz3pp
	 Wrldm0jPfjlkpZfPjpM4RlAWVY98FevuWd26vjm4ScViQ/vEqZPhAdTB62J4FH6IHiX+I
	 Syl04r7gs5/9VyRaWklf9XoF0Dtw2wFu1281NMhE3l8Vh1Vk8OTEG/lwDxaSYjs4lzzQL
	 ZpCElbWeJIo3GiY/Tz7VI36lDyFk+8D7TfpPYdxXdy9CY7StJXdNgSeqYwlVARCzD3PDt
	 poA2dwQx89nqIAcRQf2sRd2Is0i3TaDDz1Izl+Lv0+9ARwdB1965woxAnH2mkt8sekA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435065;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pQeFNIGBbJmJ5umJy7PMP0ODdISn45r9clX0a7wMd7E=;
	b=juOQTgpuLzVakp//2WVptmFjEmlKEFiQD3+BTbzUmik/JgofYKzZZyUNqAtTVybfcgLF
	 sCSw1e+1aHoB9DE57/mCO69Bfd2AJ635Up8x7MYZzG0LpD51yfRVAWJGeq1HtO6KIMEut
	 ka2NF2pLPWMGHJHPKAoQ+Qz4kNHJQpo5SiZWIXBYKAcciyQYAqmQtwGc4GoBX4V8MItZa
	 4/+KzEGddfHMaJ2VwVn8pcVtDYC7t1CIADa3DwaTK5EscS6WCJQZnulHHGVMMGk9zBAAa
	 8+1TGWPRrhXVp7hs/lJBqmZY+3zJC1P4EKAF3TXAxjGi+iDhhlLoxg2xwyUwOaoUmWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qJ1xL2HE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06013606A31D;
	Wed, 16 Dec 2026 15:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qJ1xL2HE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AA101F00936;
	Wed, 16 Dec 2026 15:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435064;
	bh=pQeFNIGBbJmJ5umJy7PMP0ODdISn45r9clX0a7wMd7E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qJ1xL2HEWYBfVlKjSOjRHAw82eSB4LsjF6ETNy5zNjC8fwq4WUNgKGL1ZNEgBkvhE
	 P0jT9cnu8q9W+1884pztR6tEbOcuyunHzhvQqcei0yu6t5YQ3u4OKZ2O5/YNvIWR8R
	 K84o6HHZehTGEfx3pXnG9uvTwAPpI9a4feXQJqqs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>
Subject: [PATCH 7.3 0566/1124] efi/zboot: arm64: Add missing barrier after cache maintenance
Date: Wed, 16 Dec 2026 15:45:07 +0100
Message-ID: <20261216145356.723113420@linuxfoundation.org>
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
@@ -109,6 +109,7 @@ void efi_cache_sync_image(unsigned long
 		} while (size >= lsize);
 	}
 
+	dsb(ish);
 	asm("ic ialluis");
 	dsb(ish);
 	isb();


