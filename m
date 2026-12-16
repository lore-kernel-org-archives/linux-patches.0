Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440073;
	b=a19mqAf5QtV1xJdH/ASpMlzyYdutqbzvLiJU/7Kw7qIYUcVuXo7W1+oN+ickfWFkiA2f
	 dYfksjBdWD9x+MSTqgeIA3lS+i+vHAaPB4NTYDM49vQZdrG26hoMkevVZSb6bkxWThLTg
	 myODnB0LqLQ7BlxgvDNPZfUAiaFryoxlwUQcLUVildz8HEqcxUaJYhbe0N8fXuJe/SuYQ
	 DriTOhE99aYkFKrwOyjGXtc3+/bfesMf2bFodwyGcimdl6+kPFsT+aJATm+PQW1N9TL8m
	 FwFMrLqyHfGEiSfLWyivG/zwH44a+fsCEgM7JUmfhW70N4JR6ICVOCWeSEUrFFRekYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440073;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=y3PEWRmSB30fm502kb+jm5xfp/c5l8Rvu6Pe7po5+JQ=;
	b=ZZVVaWuAR31Ee0yPyijntMi9LPZ52dBaHqUAoN04MOSiP74NzEgZhKHj/1Fm8Ev4jq3b
	 QVTkN8B74FCpC17BOa2PrfyvRQzHT2bHzpocILFyEgZcbZba/ewh0wat9xTKgl827lbTL
	 Bq8bQGJiYShZp/LUbYUR24fjL6G/ZV+SLnPxEmVmPZ0DetJoeb2s/gvdbwNt9ZKVRVk2I
	 4e3kNBHE2t182BOPsQgkL36e9DC4lIzKHX1neihd0Bv/dD/LVdZzsmvhxgAX2ZEMIxeP3
	 1TJWxBwZEQBh6zp08iEdGfE1/VA9BfH2yo6ji6ljZE6OBezJGNZLruXFPKaXVfVc8xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VYaM9VuS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814AE606A320;
	Wed, 16 Dec 2026 16:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VYaM9VuS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F18A1F01562;
	Wed, 16 Dec 2026 16:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440073;
	bh=y3PEWRmSB30fm502kb+jm5xfp/c5l8Rvu6Pe7po5+JQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VYaM9VuS5AoKVFmDkuDg6HqP2WLdim052ocK53IM92K/WlJZkGGSKZtNF7PKs5Vzh
	 X7JHV+qnjP52KIh95Eu+yupK27v7MTYge2qkLTGiQa1cDqSI43KrjICYxkV9rf6PFX
	 FKNZvPjUwY+JYF0zhWY+OG/ziLpAT4tECRUn/eNI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Miguel Ojeda <ojeda@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 886/986] x86/rust: avoid duplication of RETPOLINE_RUSTFLAGS in recursive kbuild
Date: Wed, 16 Dec 2026 15:52:25 +0100
Message-ID: <20261216145350.192816122@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Thomas Weißschuh <linux@weissschuh.net>

[ Upstream commit b21a7b379e7c9cfc9b8683f35f146ef52d580611 ]

Currently the initial modification of RETPOLINE_RUSTFLAGS is an append.
There is no initial (re)set of the value.

When kbuild is invoked recursively, for example through a top-level
`make pacman-pkg` invocation, then the inner instance of kbuild will
inherit the value from the outer one and append the same values again.

Switching between recursive and non-recursive invocations of kbuild in
the same build tree changes the Rust compilation command line and Rust
code is rebuilt. While this is harmless, it is slow and unnecessary.

[ Since commit 1eaa31fa4112 ("x86/rust: use `-Zindirect-branch-cs-prefix`
  for RETPOLINE builds"), this is not harmless anymore: for Rust < 1.91.0,
  the duplicated flag is `-Zllvm_module_flag`, which breaks recursive
  builds with `CONFIG_RUST_INLINE_HELPERS=y`.

  For reference, the error looks like:

    module flag identifiers must be unique (or of 'require' type)
    !"indirect_branch_cs_prefix"
    llvm-link: error: linked module is broken!
    make[2]: *** [rust/Makefile:806: rust/kernel.o] Error 1

      - Miguel ]

Replace the initial append operation with a regular assignment. This
avoids the duplicated values in a recursive kbuild invocation and
therefore also the spurious rebuilds.

RETPOLINE_CFLAGS is not affected as it is always reset to a fixed value
further up in the Makefile.

Fixes: d7868550d573 ("x86/rust: support MITIGATION_RETHUNK")
Fixes: 1eaa31fa4112 ("x86/rust: use `-Zindirect-branch-cs-prefix` for RETPOLINE builds")
Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261201-rust-x86-rethunk-rebuilds-v2-1-ea701ba5400f@weissschuh.net
[ Reworded for typos. - Miguel ]
Signed-off-by: Miguel Ojeda <ojeda@kernel.org>
[ sashal: adjusted context because RETPOLINE_CFLAGS uses cc-option instead of CONFIG_CC_OPT_INDIRECT_BRANCH_CS_PREFIX ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/x86/Makefile |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/x86/Makefile
+++ b/arch/x86/Makefile
@@ -21,7 +21,7 @@ RETPOLINE_CFLAGS	:= -mretpoline-external
 RETPOLINE_VDSO_CFLAGS	:= -mretpoline
 endif
 RETPOLINE_CFLAGS	+= $(call cc-option,-mindirect-branch-cs-prefix)
-RETPOLINE_RUSTFLAGS	+= $(if $(call rustc-min-version,109100),-Zindirect-branch-cs-prefix,-Zllvm_module_flag=indirect_branch_cs_prefix:u32:1:override)
+RETPOLINE_RUSTFLAGS	:= $(if $(call rustc-min-version,109100),-Zindirect-branch-cs-prefix,-Zllvm_module_flag=indirect_branch_cs_prefix:u32:1:override)
 
 ifdef CONFIG_MITIGATION_RETHUNK
 RETHUNK_CFLAGS		:= -mfunction-return=thunk-extern


