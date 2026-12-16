Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438927;
	b=CBI4V327yorKRMFvMswXA5r+vqWGlxS4Q//sK7do+sGUpd0Se8YNsqQxXzZCf+64Pg+N
	 S0bmfQD1jL90w05Y5k+UpdywM5cUJdSZuDHrO+vd81he9FSpoiob0o8lFa7dQjS2FVrRE
	 dHVOB3nJrXCAGYrcx9zYBtu3aadkjAgSNdzVMYHBKYGc2q32/fMRpuE0gNB2RpHlsKg1q
	 tkLzCjIiWFN0hPCUY6mGVzoJNpOs808gGqWynXYIUboJCdw/Xz22CKJMqpjrxAmMFT/Nq
	 9d9opGqwR6UlsJ9Y/zKle1uVhayxWcw4gW9pb+JkKFZ6CwCOR+pXQD4Gz7xjPTGqiJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438927;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6uAEwMsH214EynBtrnkzBURv728igzo57PFlF46qSmU=;
	b=04Y6g6JngXhKEJLanW575ui4SSBxDREKGqw6IUMQTa5djh4naO+uV0joO81ZBEXAu8dU
	 8a7uJ6RLoQQHl/ZFXQerrN20TG/WP0w4tNu/iVw/4m+QNirNbvA3J2QmSg+wpN2xFe3lf
	 SQ2CMTSwIrS/MJSZ0pXZEY9UoUDxJOZ24wKQ2OXJnDxEPiYa0kzr3+q32tBWVsG16kCbF
	 1qMuq898jeV+7gomFRQZ8xXiwThiLDHEH+3+BoAlpRkvLcr53MWn5UeeLCTwdRpqopV9x
	 AnEOhp5FqPg7U75EPtnP4WBU0eEeqrZkbOtxxBF6EyOaaIXLamkiQImUh2Il4MqC8vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=glGRjKXm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A3B606A321;
	Wed, 16 Dec 2026 16:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=glGRjKXm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43A811F0156A;
	Wed, 16 Dec 2026 16:35:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438926;
	bh=6uAEwMsH214EynBtrnkzBURv728igzo57PFlF46qSmU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=glGRjKXmaqudE5Rp3g7ZhMaXdz9un6oYUDTD61CsJ9YDtJnlOvDBtEH8L+qrJtDOe
	 gfTP4D5ikRGDwZzfQukLzJQA3iyhFY6zVDB5AXPAkhx4Cv69jSi31PcuGCSJzaGUz9
	 0O3QqJu53a/lJpgMcZkJdm7NFxAWpATdPZkdAoGQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ard Biesheuvel <ardb@kernel.org>
Subject: [PATCH 6.18 479/986] efi/zboot: arm64: Add missing barrier after cache maintenance
Date: Wed, 16 Dec 2026 15:45:38 +0100
Message-ID: <20261216145340.527131474@linuxfoundation.org>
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


