Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433912;
	b=wdmzptdN6gjjbO3w6hw9b8sxps2r3lO8mXA40rXoShc0Shbobk7hhJtO5cx8cH4mCR+X
	 yk4jQtWJJrDnPf/EzvblGbw0A3qhkrFPuinCZ2JYu8eIj+JzowLcRjirKZ8OjwpMJnk9h
	 S45w1xH8wu4VJ7/7DfvlE+antKTELwZ6mw/fZ73vQ2ynwBLSf6Z5Qge+56QZ9EJnfT28S
	 3uryT5HXcv/tgcd/4QVg3KbA1+jDoa2w0k+O1AaEHmdgWYlsO9jjn9LPbuvlwAwFad6Sg
	 HTJM9JKVHJGQVs40DC3CRzNwYYah4u3Da0NFhZayVkh/GmWaRJxZuKTLc8Dze+Pybsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433912;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DSSMD2jVEezB4RZbqTlMeZ8vH0lCg/0FS/+fCA5L1AA=;
	b=yMfXx6B4N7PlIO1oCZr6Hy21QYLh5u09ZWRVozCX2EO5Utlidh4iohkzz+rwsh8AN22w
	 mHRcuyGWY8+z7SAViu2OeNvZTNUkDXiKnGIwn5kV7ce8AyKsf74lJga2NXbLa67at3juS
	 lJOqOcuxVXeZPhCLwa5Jup9vKnlgnssorzhzOzEF3TqbFE4FpopP5+fzxOorNW2XO2H7b
	 nko1nYn/cYTSEP8d9UrQVNG2T/4dbIIKlkMxSmjD5G0uCNSzIbNBF1kJ5crRXZv1DGzRb
	 n4hdF1Iol+mMy/IbgkVd3cAIelaypWfpKVlkWhLXhKj5hvytQuBMxWlSpDt6FF+jqVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="E/8t229i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72337606A31D;
	Wed, 16 Dec 2026 15:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E/8t229i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B39B11F00936;
	Wed, 16 Dec 2026 15:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433912;
	bh=DSSMD2jVEezB4RZbqTlMeZ8vH0lCg/0FS/+fCA5L1AA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E/8t229iw2brl1GdpR9pmOcLqLeS0JzJ0ImuX1QjumP2Wq30Pett5dFHpyYp9VhTv
	 GCy4vVcnKQKZ+wYLwEOOQW/PVjCQQsyffq+IsXHUNxPY5nf4CcbnrQtW5TztxOQ88A
	 pfddLfMBQQdQ2RWpNnJIn3PoSKfMuEckUYiulhjo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	kernel test robot <lkp@intel.com>,
	Dan Carpenter <error27@gmail.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0365/1124] powerpc32/bpf: return false from bpf_jit_supports_fsession() on ppc32
Date: Wed, 16 Dec 2026 15:41:46 +0100
Message-ID: <20261216145351.562508130@linuxfoundation.org>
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

From: Karl Mehltretter <kmehltretter@gmail.com>

[ Upstream commit ba4564fc66ae796f5070925b803e8f3039423ffb ]

bpf_jit_supports_fsession() returns bool. Commit 92258b5bf1ec
("powerpc32/bpf: Add fsession support") made it return -EOPNOTSUPP on
ppc32 until fsession is validated there. The negative value converts to
true, so the verifier does not reject fsession programs on ppc32. Such a
program loads, and only attaching it fails because
__arch_prepare_bpf_trampoline() returns -EOPNOTSUPP on ppc32.

Return false instead. The load then fails with "JIT does not support
fsession". Tested with a ppc32 kernel on QEMU g3beige.

Fixes: 92258b5bf1ec ("powerpc32/bpf: Add fsession support")
Reported-by: kernel test robot <lkp@intel.com>
Reported-by: Dan Carpenter <error27@gmail.com>
Closes: https://lore.kernel.org/r/202608010958.cYfBCQAC-lkp@intel.com/
Assisted-by: LLM
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Signed-off-by: Madhavan Srinivasan <maddy@linux.ibm.com>
Link: https://patch.msgid.link/20261003184226.76740-1-kmehltretter@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/powerpc/net/bpf_jit_comp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/powerpc/net/bpf_jit_comp.c b/arch/powerpc/net/bpf_jit_comp.c
index cfe01c3544db5..91b4599fd6010 100644
--- a/arch/powerpc/net/bpf_jit_comp.c
+++ b/arch/powerpc/net/bpf_jit_comp.c
@@ -584,7 +584,7 @@ bool bpf_jit_supports_fsession(void)
 	 * for fsession and trampoline on ppc32.
 	 */
 	if (IS_ENABLED(CONFIG_PPC32))
-		return -EOPNOTSUPP;
+		return false;
 	return true;
 }
 
-- 
2.53.0



