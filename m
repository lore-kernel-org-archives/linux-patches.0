Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913346;
	b=Cl6gRJI/yHPGM6WRBYpHdxX5jIu9edmTHrm8f3HfqI3f+Ah2vBrYvSB4tw2nHZArAmGy
	 FpmESmBiX9zj6WfPnTsTfljr53fQeOEliJ5oIw2dObxyqmwC+VIwu5D9oU0Z45tsk6tDH
	 DeyESOf7+bB+rSTGXsJ0jEki01Oq7oIFcjMZemUsupkSiS9Q51LsiENEc65ot8wKLOqPJ
	 H8WCSBd7mve2lrnrWyWsuodjY1AM8XmgpCHu2xdkyYBL/EnHfoKafy6692owolzfN0poO
	 +3FJVfOwksJ8YmdInY2jp4jIYNSrLLLu4lS7WQe52SrwrHlaHSCZ01pQuh54xO6T7Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913346;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SW8CSefPtGDqJ19wAOvP2X7QYmD/my8cHwYJAkhZcw0=;
	b=WF2p7pvOU/qFSpYC5/hCSLphuoLrYOEw6F2jq4jgy1s73jzAGnEABeicUnm5krpXmzc7
	 ZQKuPrpNiE6ilvALeIBsymz7H121h19dmzJslyNXfOEHh1xm86Ifzc/BmwnYHVKpPWCet
	 Ncuo9Ody1xRi/jIWG9d/dMVp96x04KKGnCmEs+2EBRi5y9DZ85ECd5K7TG0SYtuHvTZCY
	 qjXA016l+GsO5w4453lvmkSLwRwYjwv4UAV+dmA/tbjNHOxSQ64UZkVAXiEKX21fqMRTC
	 7bMQV/Cc9lPrDKk/J5x0AuUY/EQYgFAjRcxnFZwFAk4lhVRvUi42ba5rLI4GOyP52gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q3TAdJ9H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D944C606A31A;
	Thu, 10 Dec 2026 14:35:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q3TAdJ9H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42C5E1F0092B;
	Thu, 10 Dec 2026 14:35:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913346;
	bh=SW8CSefPtGDqJ19wAOvP2X7QYmD/my8cHwYJAkhZcw0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q3TAdJ9Hi5UwMLZilPPiNN+2Gfn2u8eMi77XG1+G55MdTRsSBIJhRCqamluiV/Lcz
	 4Ggg2m9Kbkc4I78hylF1v7C8aBJ9QbfAJQjuq+RBMRWYKaNS/TVndMXyCf0bgo5+dQ
	 ysTXalvTcjsvtk0UEBIM2T0BtyhQ4MdbYTOBKLJ8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rong Xu <xur@google.com>,
	Snehasish Kumar <snehasishk@google.com>,
	Douglas Anderson <dianders@chromium.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Han Wang <nesthanwang@google.com>,
	Yabin Cui <yabinc@google.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 463/588] kbuild: AutoFDO: Disable Profi (-fno-sample-profile-use-profi)
Date: Thu, 10 Dec 2026 14:38:55 +0100
Message-ID: <20261210134043.699888368@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Douglas Anderson <dianders@chromium.org>

commit 3df238d7a9f5ac7d78115958fd7a36139f61ca34 upstream.

Starting in Clang 21 (LLVM commit 2fc4a4a9d3a8 ("[Driver][SamplePGO]
Enable -fsample-profile-use-profi (#146795)") [1]), the Clang driver
automatically passes -mllvm -sample-profile-use-profi whenever
-fprofile-sample-use is specified, enabling LLVM's flow-based profile
inference algorithm (Profi) by default.

However, as Rong Xu noted [2], the kernel's AutoFDO implementation uses
flow-sensitive discriminators (FS-AFDO), and Profi has known issues with
FS-AFDO that degrade runtime performance compared to LLVM's original
profile propagation algorithm. In addition, Profi's min-cost max-flow
solver (applyFlowInference) can hit pathological compile times (30+
minutes or hangs) on certain kernel control-flow graphs when profiles
drift slightly or when combined with GCOV [3].

Pass -fno-sample-profile-use-profi to disable Profi and restore the
original profile propagation behavior that kernel AutoFDO was tested
with. Guard the flag with clang-min-version 210000 since it was
introduced in Clang 21 alongside the default change, whereas
CONFIG_AUTOFDO_CLANG supports Clang 17+. Note that cc-option cannot be
used to probe for the flag because cc-option invokes Clang with -Werror
but without -fprofile-sample-use, causing Clang to fail the probe with
-Werror,-Wunused-command-line-argument.

Although SampleProfileUseProfi currently defaults to false in the LLVM
backend and is only enabled by the Clang driver, explicitly pass
-Cllvm-args=-sample-profile-use-profi=false in RUSTFLAGS_AUTOFDO_CLANG
and --mllvm=-sample-profile-use-profi=false in KBUILD_LDFLAGS as well so
that C, Rust, and ThinLTO flags remain consistent even if rustc or LLVM
defaults change in the future. Unlike the Clang driver flag
-fno-sample-profile-use-profi (added in Clang 21), the underlying LLVM
-sample-profile-use-profi option was introduced in LLVM 14, which
predates the LLVM 17+ requirement of CONFIG_AUTOFDO_CLANG, so no version
checks are needed for the Rust or linker flags.

Cc: stable@vger.kernel.org
Fixes: 315ad8780a12 ("kbuild: Add AutoFDO support for Clang build")
Suggested-by: Rong Xu <xur@google.com>
Reviewed-by: Rong Xu <xur@google.com>
Reviewed-by: Snehasish Kumar <snehasishk@google.com>
Link: https://github.com/llvm/llvm-project/commit/2fc4a4a9d3a87a9e11c48ef25522aa17c2a71003 [1]
Link: https://lore.kernel.org/r/CAF1bQ=S52KWHopqxksctbBirFEr5Mz1dKKMAoWh-dqLHii3Nig@mail.gmail.com [2]
Link: https://github.com/ClangBuiltLinux/linux/issues/2188 [3]
Signed-off-by: Douglas Anderson <dianders@chromium.org>
Reviewed-by: Nick Desaulniers <ndesaulniers@google.com>
Reported-by: Han Wang <nesthanwang@google.com>
Reported-by: Yabin Cui <yabinc@google.com>
Link: https://patch.msgid.link/20261106113800.v2.1.I0b27923381ef34cc99cdf8b65fea2e1bafce6370@changeid
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
[dianders: Drop the RUSTFLAGS_AUTOFDO_CLANG change; not in 6.18]
Signed-off-by: Douglas Anderson <dianders@chromium.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 scripts/Makefile.autofdo | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/scripts/Makefile.autofdo b/scripts/Makefile.autofdo
index 0b14a05726ada..19864df44443a 100644
--- a/scripts/Makefile.autofdo
+++ b/scripts/Makefile.autofdo
@@ -11,11 +11,13 @@ endif
 ifdef CLANG_AUTOFDO_PROFILE
   CFLAGS_AUTOFDO_CLANG += -fprofile-sample-use=$(CLANG_AUTOFDO_PROFILE) -ffunction-sections
   CFLAGS_AUTOFDO_CLANG += -fsplit-machine-functions
+  CFLAGS_AUTOFDO_CLANG += $(if $(call clang-min-version,210000),-fno-sample-profile-use-profi)
 endif
 
 ifdef CONFIG_LTO_CLANG_THIN
   ifdef CLANG_AUTOFDO_PROFILE
     KBUILD_LDFLAGS += --lto-sample-profile=$(CLANG_AUTOFDO_PROFILE)
+    KBUILD_LDFLAGS += --mllvm=-sample-profile-use-profi=false
   endif
   KBUILD_LDFLAGS += --mllvm=-enable-fs-discriminator=true --mllvm=-improved-fs-discriminator=true -plugin-opt=thinlto
   KBUILD_LDFLAGS += $(call ld-option,-plugin-opt=-function-splitting=all,-plugin-opt=-split-machine-functions)
-- 
2.53.0



