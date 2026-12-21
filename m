Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870080;
	b=lLtBkacTkZJ3O2HxoCjbLNsgFkocl/RVxnkyKxT89cv6aQ77Ygq/8D+tNO2xahpNFgUH
	 66cZRklOJia26J98Wl6jRNDwTMGkPdg/VPrm6lVE4Ur5lF3ofhH8mXIQ/iR8Soi0R7Ik9
	 8Jee6n8vvhYbOR2tHgRcY2YaxgGY5Tw8U/ImEXVGsTi6BSQ5T2aOqSZjaQjksucQx/+E+
	 63617JHU+m7BslBYJlmwwbP3o0lJFHZYaEk8eA0rYW8l4ckFEMkkfn46R0C+FljUE+JuB
	 clq4luPWPQ9zUqPAwML3442lAFuGodgxrVqZlAUaueiA9XS0n/JLIGuPFewjQGHIJlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870080;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lGcjqe3RF48viVfwP0PScVv12X9w9q9rH7uUpM7oZK8=;
	b=IBtioFapzki6G15/sp4rkmmPsI49XxNnkA8o3zh3FHO7y3V3gEgXW5DvywT70EuOLjcK
	 +djzxsuKaXRzdPHEYAxgU6Sm+0diuf1gsbpAmxsxTEHYafY80YCSy+v3ero+7nK35Y9Y/
	 rTnDGpDxr+7qfZmyrxd2cd134lRlbDwqCvkF4llBRDtNsYNAZ5k0QU9RgMYp16vdsU5gQ
	 sdALiiuCOtW/GR7ZiDRNbvwLBWgNiYco3pTqEPbJiO7wdPbgHJ707NfjqQY6S71UXxRQg
	 Wyp2DlZ55VM+Iaqa4uSW4EjUj1xiGaJgHDM9XL6ErA97GJHTYauc3xPYnRrZIcVeEcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jvl3Pibr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1227F606A31A;
	Mon, 21 Dec 2026 16:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jvl3Pibr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7394A1F000DA;
	Mon, 21 Dec 2026 16:21:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870079;
	bh=lGcjqe3RF48viVfwP0PScVv12X9w9q9rH7uUpM7oZK8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jvl3PibrorqeJmHgWEVBafpx+MuILnbQCDp482QuQDKeVOArvZv5I//9KZr0jSiEe
	 pTa23wDaziLLwhgoY8huHbpEH/qvXEBmNa0hxTejhPjyGREVUsMqcWK+4sT9ASjew5
	 qTaxy8AfhPadqa/g2g2ydxtdSxUaJkoArbhnHEyQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 293/336] kbuild: inhibit all Python bytecode writing
Date: Mon, 21 Dec 2026 16:53:54 +0100
Message-ID: <20261221155110.185619586@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index 1c5aef42c674d..e7d1ab80aca46 100644
--- a/Makefile
+++ b/Makefile
@@ -635,6 +635,9 @@ export RUSTC_BOOTSTRAP := 1
 # Allows finding `.clippy.toml` in out-of-srctree builds.
 export CLIPPY_CONF_DIR := $(srctree)
 
+# Don't leave .pyc files in the source tree.
+export PYTHONDONTWRITEBYTECODE := 1
+
 export ARCH SRCARCH CONFIG_SHELL BASH HOSTCC KBUILD_HOSTCFLAGS CROSS_COMPILE LD CC HOSTPKG_CONFIG
 export RUSTC RUSTDOC RUSTFMT RUSTC_OR_CLIPPY_QUIET RUSTC_OR_CLIPPY BINDGEN
 export HOSTRUSTC KBUILD_HOSTRUSTFLAGS
-- 
2.53.0



