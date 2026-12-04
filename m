Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381239;
	b=kxwnr5Sk02BE4HGuhBnsRjA8AL8/G19M1VXX+GF/Kvqn31GR/WZWVtg3173Z1PHW/kcI
	 wWnw4j7AkytNZwHuC/JciEwlQiNUia5MVkUkcV81ommIg4MPWZbUoq9uDyAUe7EtMtMHz
	 AZS8bBAavcMKek0mfZsCg4NQ5qzGZdCRpqXY0U6Y1QGXfTYSvwLCt5fjwK6/s0ZSuvFsg
	 aAhFj0WJnPZ57E6Vu22LmF1W5tzL8urt4QRfVMbxQ/KUXaU+7Yq4Z+d8B0Md55M+mUfD9
	 uKvxDB7tqz6YpKxGBNECQaspd8553BzVPrJrPU+oIDURbjxUP00G7haw9IUDfdOAbIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381239;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WoOEey7/R19FjF9r0CYr/ryPzccNiLTupRJ+o+vevWw=;
	b=pDyaJ42ozsb00IpC3rN5aZy80GTIG0BNQJ1BVtAdAWOVzFJ97CPh8sUpj6Epc1P3WPqj
	 3BOCUNDAw9e5iHU1W0LcOnq5c5Ju5zPx94tDwy+mdjdQIRMNaG88WHT/ZCHyTlocREUtl
	 dsKLGWu4dxWRGQrwY0zXpBLHimzgO4qYPuUfaUvivlInOudffNs3vZneJ/sq188Vbk+Rq
	 vpexm4dN+OPBUt7JL08etBBlj7VHeSofyi6l3IhETTghm+JLsma7n++pl80H7B4ezKre4
	 O/eE2zpbafNtgY8CFG9P6iV1M38de9JgILmwFSCWJ4j39m19LzGuuVNH/+LuhaqIg0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="G+/96tb+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA188606A32D;
	Fri,  4 Dec 2026 10:47:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G+/96tb+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CC7C1F000C2;
	Fri,  4 Dec 2026 10:47:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381239;
	bh=WoOEey7/R19FjF9r0CYr/ryPzccNiLTupRJ+o+vevWw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G+/96tb+TFgcU2NwcyVYbf9R07D4GbndPeWPvsBz8GHZP3egXlGRWOH3TyR76JZBH
	 2fN3pzf5nilk3bWQyeVQlMrXdp+G+wCAKXR7CLkg8ByMwRY3Q+edER3olhRaWbsapw
	 yWcux5X1HnziHG4PYLyiL+Fz5+ey423nLWZFtxEA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	Jisheng Zhang <jszhang@kernel.org>,
	Paul Walmsley <pjw@kernel.org>
Subject: [PATCH 7.3 579/742] riscv: unaligned: fix __setup handlers
Date: Fri,  4 Dec 2026 19:07:23 +0900
Message-ID: <20261204100650.516828653@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>

commit 27fc871b963183d9371cc838c1a543033d91357f upstream.

Returning -EINVAL from a __setup() callback cause invalid
unaligned_scalar_speed= and unaligned_vector_speed=
values to be treated as handled. obsolete_checksetup() treats any
non-zero return value from setup_func() as success, so an unrecognized
argument is silently accepted instead of being reported as an unknown
boot option.

__setup() handlers return 0 on failure.

Fixes: aecb09e091dc ("riscv: Add parameter for skipping access speed tests")
Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Reviewed-by: Jisheng Zhang <jszhang@kernel.org>
Link: https://patch.msgid.link/20261111-fix-riscv-unaligned-v1-1-0722514fc1e4@mobileye.com
Cc: stable@vger.kernel.org
Signed-off-by: Paul Walmsley <pjw@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/riscv/kernel/unaligned_access_speed.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/arch/riscv/kernel/unaligned_access_speed.c
+++ b/arch/riscv/kernel/unaligned_access_speed.c
@@ -322,7 +322,7 @@ static int __init set_unaligned_scalar_s
 	else if (!strcmp(str, speed_str[RISCV_HWPROBE_MISALIGNED_SCALAR_UNSUPPORTED]))
 		unaligned_scalar_speed_param = RISCV_HWPROBE_MISALIGNED_SCALAR_UNSUPPORTED;
 	else
-		return -EINVAL;
+		return 0;
 
 	return 1;
 }
@@ -337,7 +337,7 @@ static int __init set_unaligned_vector_s
 	else if (!strcmp(str, speed_str[RISCV_HWPROBE_MISALIGNED_VECTOR_UNSUPPORTED]))
 		unaligned_vector_speed_param = RISCV_HWPROBE_MISALIGNED_VECTOR_UNSUPPORTED;
 	else
-		return -EINVAL;
+		return 0;
 
 	return 1;
 }


