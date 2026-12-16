Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435051;
	b=WsnWVvGaSKvlcO1ymzi7eFkvV6HpwU0j39Yt0NcQBwDOW1bXLcf8Cd1WEfK1CTnFfqB1
	 7Zv2m2jOFEB6bnc04ZWgB9V2Vyhei9ONbhzKnwazsa8od8bPV5W/GacBkTkCxk+0EEtad
	 U7IA/c4oVa8HUKDvnpiR1w8us63OQ+6BIAww7ihiKBhh9rP1hXCyRNyBWFXP7HFoH9K5G
	 4GY2n+iIM3XxF4WDa+NdAIMCNrweYPT0W9TxE7iqacWH9/PR6g4Tbcr5HSvjWX9sL4/wI
	 jgiyw1WiShwvEM9lbyjT3jWS9XDLp5Cap0pYTLNxdwT0i/pobO02GvdD7ApITc5TqEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435051;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DNFcTW6OU/m+kefb1hkkcJg0/kfnUe0LMnwaWmDRERA=;
	b=DJtDJIAonnBBrfyopZtlZpJ5bstvWYIIMoTbKziYtwiLjSEz4iGiCGo0fptFf/+4G5C/
	 VdUlYrSk0D5Stl+vzzhQCf4SiElHkYZU5XYCjCFTYF0kwAvtpBj8wY1cZs7st4PARBbeR
	 FKaqN5gMCiEve3IFCRt7s2zvV9koIbO8BktNHqrUu8ltN6tHtJ9rZXZg2RQYW/ep8OdDT
	 wvoDBCr7TxBPEZAytsOF8r7QPkBrjobLmVQhXMysGVacTl53jw5/W5o1rNBzyCAVJ4RUa
	 q33nnidNmaAgjJLdsoEGVi9zIQuvsqdmaI8uWl3CtiNM/u70iOwA7IV6kY4UGcjyzzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nE5NhDto;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4599E606A321;
	Wed, 16 Dec 2026 15:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nE5NhDto
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937E01F00936;
	Wed, 16 Dec 2026 15:30:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435051;
	bh=DNFcTW6OU/m+kefb1hkkcJg0/kfnUe0LMnwaWmDRERA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nE5NhDtoUlReGFTWr/3e76s4liJ1oj1g0OfXRk70VWqdbuP19R3mw35AKToTKohA3
	 Yzhzz3Bz3LD/Y2RwREXkVrTlSFrJxvQr+wceb3jDfW/53OwvJLM4Rz+utjIdXL2c23
	 Jek0Z+CMhUQk4AaZ82XQKcLUKBDzQDp0PyAht6fA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 7.3 0561/1124] arm64: pi: Add an ISB after mapping the FDT in the initial ID map
Date: Wed, 16 Dec 2026 15:45:02 +0100
Message-ID: <20261216145356.593291980@linuxfoundation.org>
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

From: Fuad Tabba <fuad.tabba@linux.dev>

commit 98032adcb615473d3948f79f7b251d5be2ee6233 upstream.

map_fdt() maps the FDT into the live initial ID map with only a DSB
before the caller reads it, so the read can fault on a translation made
speculatively before the mapping was written. This early in boot,
VBAR_EL1 doesn't yet point at the kernel's vectors, and the kernel fails
to boot.

Add an ISB after the DSB.

Fixes: 84b04d3e6bdb ("arm64: kernel: Create initial ID map from C code")
Cc: stable@vger.kernel.org
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/kernel/pi/map_kernel.c |    1 +
 1 file changed, 1 insertion(+)

--- a/arch/arm64/kernel/pi/map_kernel.c
+++ b/arch/arm64/kernel/pi/map_kernel.c
@@ -211,6 +211,7 @@ static void *__init map_fdt(phys_addr_t
 		  fdt, PAGE_KERNEL, IDMAP_ROOT_LEVEL,
 		  (pte_t *)init_idmap_pg_dir, false, 0);
 	dsb(ishst);
+	isb();
 
 	return (void *)fdt;
 }


