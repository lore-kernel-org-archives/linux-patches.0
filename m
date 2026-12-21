Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869521;
	b=svllhkZ72Wk89l2PozCUskDYo8l/jIkxHwB1tIDhdurSelpWmS+fkMQ70EGZmBIB8JHE
	 gfnjnBy6M1i7JnzC3X0S45dJapcOHTWxq9GUQl0P/4Yo5qke+eF7W82Qs94YiemY6kzcL
	 NrjrFS0FOGik7fU+H1hqv6hUqbEetYxqod8ouzbjCGBMEpesurnfaDdmpWaiEItqIHVBT
	 t9t7VtKpTWv5MmwUjbwar6Jl15qXBXJAH8OdLtNaQU4eDerd30D+ElEPBGz45ALy/7d7K
	 hn7kNYEXquEg6b8Gi9cpj3V1Ye8AQ3GLYn0UoYEQX1Pd6SuGDGTJO7bnuuHvZs1J+3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869521;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U4mg9TRFavCxshKkbPbY+cExguyKjpwjPsmaOdZsfZo=;
	b=TTrD4mIGZfas4t+QfTp9qNPHPwAsZeebfJ9ktJYS6May2IOOlGxTjDqYvGv/DjYeOmeL
	 v/hsdz+eEgVLRw7yXpJMGwlqjML/4iLPq88s9kuiG3t6BrmVHYLrBFVMbbH56BA68fPAR
	 GqCS76MLbtlyOAeFkcHt2RLv7V6ggUcfMv56ib/Y2h54KGKNRsV2iITscE2ZZqbK3D4/j
	 dCl7iTKstmo1+pWgAzxkBd2ovht7G3iNJ54h8dqDRPxMXJzKhKGLqpvF8vksT/UERtFSn
	 GBVhthgVigAPjhThNI+PO37OeLHi+j7uRH1CQ9SQ7A0l3K63urOdRLsTJOOQFEMO6Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OFYVJccg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 068C8606A31A;
	Mon, 21 Dec 2026 16:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OFYVJccg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D0F21F000D9;
	Mon, 21 Dec 2026 16:12:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869520;
	bh=U4mg9TRFavCxshKkbPbY+cExguyKjpwjPsmaOdZsfZo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OFYVJccg0iH0F7sujHsG7EKZT/JBuU7P5vklqC2WiUuOShvyDvel8bO6Zed2kWHK2
	 gMfFFw+KxkMbPSQBICuZAEIFvjZC8nqgdTSHn1dTT5X4uGshacK3/ZjFYs10DUrDa3
	 W+6HhNl+27h7G+sc7kPnt/NfywwCw+0X+I62Do6k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sven Schnelle <svens@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH 6.18 067/336] s390/probes: Blacklist functions to avoid recursion
Date: Mon, 21 Dec 2026 16:50:08 +0100
Message-ID: <20261221155104.883081650@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Sven Schnelle <svens@linux.ibm.com>

commit 5e50f9d9b004c8b20bf62edd92bda015fbe14258 upstream.

Add NOKPROBE_SYMBOL() to probe_get_fixup_type() and
probe_is_insn_relative_long() as they are called by kprobes
itself.

Fixes: 975fab17399a ("s390/uprobes: common library for kprobes and uprobes")
Cc: stable@vger.kernel.org
Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
Acked-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/lib/probes.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/arch/s390/lib/probes.c
+++ b/arch/s390/lib/probes.c
@@ -114,6 +114,7 @@ int probe_get_fixup_type(u16 *insn)
 	}
 	return fixup;
 }
+NOKPROBE_SYMBOL(probe_get_fixup_type);
 
 int probe_is_insn_relative_long(u16 *insn)
 {
@@ -159,3 +160,4 @@ int probe_is_insn_relative_long(u16 *ins
 	}
 	return false;
 }
+NOKPROBE_SYMBOL(probe_is_insn_relative_long);


