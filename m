Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436484;
	b=BEN6OKNmT0LSLuKEBYM66+Di5dyERScrGoHInyapyK3+llC3bFUVQLJJgGqefTEnjhQc
	 Hk4vlLCzb6UC4nRRgCfh/eZkXZ3/V8vutaeajZF+2JoqNUWCnXPyYRTp7JCGPF0kzUnRl
	 QypyZSyVlTX2Lmm1zLIwpU7xXg4lkWnU5U554rGGPwAny4mqkP6C97P4Zr7U42L6LVmqp
	 UBP4uvHWrJU3OK4vp4jeBbpGlyqhhAyPHzpy+rYa9ZSX9vKTdnF3LNIfXdkM6uuXkItf/
	 ecd0tn0QT3Uiuc/mC8DkxT8F6+f6PdNFAhKWVj0sk5f9KtvdsWmEs+oay1DZ+MZs+lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436484;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Yx3kmPZBVQE1EKfO15isN+kgSc9Yzra/Huk0zVOcyzY=;
	b=wAzF17cuEzn0KQt4IQHw/L2IZ9siTOzaIyULrBnxfFQDNJweHOtjj222hGPFgzvevyL+
	 jFx1gppy7Ahhbjj42n2lD52OJYIw4NT1D9uEyJhJ7owSab867jW0ZltxwdDwNsl9h2lN9
	 ouAmykLvwVsWeNUcRYgzoM3TFjg1rQkww0ur238ByAse7/4Gk0ImMa61qAG6nmXdux6kI
	 9S5l4KUR9D552T3WG8Z1d5nsgJcR52yH4o8RHJHqDdwJcCKgNDkxzWxbZSYOyLXizku40
	 mieDU14xCJceYmwOf4mTPdFyYtrQll3QRYOBNLReUFLw4EiwTVqabmHzWeLo7KJ8A5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="qb9/iP+D";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF1C606A322;
	Wed, 16 Dec 2026 15:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qb9/iP+D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6B7F1F00936;
	Wed, 16 Dec 2026 15:54:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436484;
	bh=Yx3kmPZBVQE1EKfO15isN+kgSc9Yzra/Huk0zVOcyzY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qb9/iP+D//hgDctfoyrRk+xshCT4XwNYZK3O3uxp7+jvMdnevDzf9KTCR9zxABIny
	 4Sx7rMHneq8vR3eonJBQLgINdz33rb2N3zsduvECVlaz/4rbyeIPwMtZx5R9Wgfvzm
	 ksWXWYRDit1z9Ww938HFiHdE8j6nBVLB/I7XCGtM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Miguel Ojeda <ojeda@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1073/1124] x86/rust: avoid duplication of RETPOLINE_RUSTFLAGS in recursive kbuild
Date: Wed, 16 Dec 2026 15:53:34 +0100
Message-ID: <20261216145409.676780023@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Adjusted context to preserve the existing cc-option probe for -mindirect-branch-cs-prefix. ]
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


