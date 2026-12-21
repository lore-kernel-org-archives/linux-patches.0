Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869302;
	b=qTWKIvXEzGmDDRoyEkFybNaEnqT5POOIU6Ubd+FVOC6dfIY/jgj9eYtxMHvOsJyRcxOH
	 cfyczn38gyPhryzDQp5rr1m8J0ijKMJl/q2BOwviBNfLqPabc3Ibfd8dKGfQdm4yDKwYy
	 4WAjexBEqoPy8nxSxJxaDcg8p/VHPZ2QE0wOI9MvHOALXULIjRsin4Jr+X3v5Yf3Ea9gH
	 uzk6e5rW2zWh0m9A9ry6t83PazNUYRV0MzGS4c4dIfJYNqg0sQuv5BqtzR69LNUVYMttX
	 Fe5XgHIgrXD/AoGlPJqoE8NMlCoxUwTelFQxLmC5lZbFnPBGaf6EbQ3TVse7v+ponpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869302;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Xw9MlTDr8cxMSkvdiqzF1Azbg0if4yzZoY1yQ9267eA=;
	b=bb3IBGVUs52xhBc+Mem+bMsxOAfSeN87xNjrk5m9eQxKItwI7QACBpVXD9JIhKDPiFzc
	 NxV4eiB3oCWlQF3hxYbLECMS0aSIF5/oDEVxYIxD0IyGA7XH9M3gMSagbXuun1KSsycqm
	 hTYCdUA/gMZUjutuAF9H4al3zPlywiyP0yNOBrTLzyZz1jmwDdWR8/7jItaFCs4ufQNMe
	 5AeWO58y0+n96bShoqa/ujJnO10RZIzb5vHG3efxuKy5i9jWXSuMF7ASOoDc6vHLu/k/O
	 24QXQU2yChjLAxWw9bQ0pB99W1DTkedtJh8mr8pRLZw5qhNKF94H+llBMQKE2JUKN6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IsvZgSen;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE46606A31A;
	Mon, 21 Dec 2026 16:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IsvZgSen
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E34771F000D9;
	Mon, 21 Dec 2026 16:08:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869302;
	bh=Xw9MlTDr8cxMSkvdiqzF1Azbg0if4yzZoY1yQ9267eA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IsvZgSen+Q54Yx0rT7BuopDpLin5EJYdwkQr4LoQi+IBgSua3X0E/2lqGVqz++ACd
	 fIg2L1pZvaj5mm79JSdkK+Ujj2xdLR6IdSkq1FKRjAyeorDSsQ0yddMu+PLlK8HVts
	 JnkpGHppyjyT8jpuGa+U7ae4k217eSpe4mxq5SDk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 342/359] kbuild: inhibit all Python bytecode writing
Date: Mon, 21 Dec 2026 16:54:02 +0100
Message-ID: <20261221155113.964755450@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

[ Upstream commit 0af5ee5b900dd8e810bd5898bc3ae51f690d157e ]

By default Python will write bytecode of imported modules next to its
source file. This is undesirable in kbuild in general and specifically
it modifies the source directory in out of tree builds.

Currently the problem is solved on an ad-hoc bases by prefixing a few
commands with PYTHONDONTWRITEBYTECODE=1. This is a lot of work, ugly
to look at and still many places are missed.

Solve the problem by exporting the environment variable globally.

Fixes: 48ebe1cbbeb5 ("kbuild: compress the kernel with pigz if available")
Fixes: a8cccdd95473 ("init: lto: ensure initcall ordering")
Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
Link: https://patch.msgid.link/20261217-kbuild-python-bytecode-v1-1-0649c7388288@weissschuh.net
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 Makefile | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Makefile b/Makefile
index ffe0993fbed44..f1303888653ef 100644
--- a/Makefile
+++ b/Makefile
@@ -645,6 +645,9 @@ export RUSTC_BOOTSTRAP := 1
 # Allows finding `.clippy.toml` in out-of-srctree builds.
 export CLIPPY_CONF_DIR := $(srctree)
 
+# Don't leave .pyc files in the source tree.
+export PYTHONDONTWRITEBYTECODE := 1
+
 export ARCH SRCARCH CONFIG_SHELL BASH HOSTCC KBUILD_HOSTCFLAGS CROSS_COMPILE LD CC HOSTPKG_CONFIG
 export RUSTC RUSTDOC RUSTFMT RUSTC_OR_CLIPPY_QUIET RUSTC_OR_CLIPPY BINDGEN LLVM_LINK
 export HOSTRUSTC KBUILD_HOSTRUSTFLAGS
-- 
2.53.0



