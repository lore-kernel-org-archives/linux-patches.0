Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869305;
	b=amMFqPfyo+B3ctJuJTZZL0jkfoXer2L9C9x9nr9KMSG9yhtqR4nZbaD7J976HZn+rlej
	 qa9yrFKXRjBD3aAUC17oI645mjIuQvcwUZ6kNwTsCc04sZxl2u6V3xT3+qwPsA9F0vjD4
	 NW4YrpaK/rSh3kdbxP3akjktaeUfw4WAWS+RN29CP05za5pd7EbDtx3ZzFra30D9xoG4Z
	 eSN0caTugHrx6YYPLoybU2Y3LcuHRWrSWFMNyAHfghXhpC87hFVePLSaEzJvmeM4W+cVK
	 lMqZtR/uAnWmwBqO8/9Y/d+yWQJgcX9GiGkuylLolzM/JYGGmTxZ8aPefu7oSuOufog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869305;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cFOJ+NUa7VIfw/lptR29M3RqJvt2OWmfOgRDs0OqIPA=;
	b=fjhRy8btXu41e8T0BYb8nd0HUORuOmUMVpZUAL1AboOUcdECKmjhiAH+v7gjc3nLiSz7
	 iu7PlMd6MByYGHwVyMXpF7xzq7XQPZkGZct0Yxmq0PVidMd1vxfHjCmk3MjaRyA3JQxYi
	 9ormP/SDSsqceB69SQR5Xm0Dcd6csjCATIiTGc1zcMqEDrKNisSfLTsq/Cts+Hne2jDc/
	 1Jxq1To3lQmtqUwOo0fVfPOpNy3THuXK/4NqL0nWE87NL2ZLfYUvl8zB7mZyCrwvWQfwG
	 +Pe9mDlM/gEqh8sjdT7TsF3qu5HUnc4kso82Qym+iObAes1+4G4DBnwQPcsWavIDyLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hnE2I19L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3D1606A31A;
	Mon, 21 Dec 2026 16:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hnE2I19L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77FE71F000D9;
	Mon, 21 Dec 2026 16:08:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869305;
	bh=cFOJ+NUa7VIfw/lptR29M3RqJvt2OWmfOgRDs0OqIPA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hnE2I19L4ZgRzlc1x/uWrwgYysmTHl6owiG93u29HP+7NX2cRx0eJoESuP9Ywq1Eg
	 HmyJd+h8mWKduwEOdXH7BjteT+WiEwxdNvsUAFsqos3p/jvXHXYl8AaFb6UI2aA8ss
	 xIEc1eQxyKHFhrC71gw/I800s7Km2XttX8YaBmII=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gabriele Monaco <gmonaco@redhat.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 343/359] kbuild: fix bash-completion for make on newer versions
Date: Mon, 21 Dec 2026 16:54:03 +0100
Message-ID: <20261221155113.987437575@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Gabriele Monaco <gmonaco@redhat.com>

[ Upstream commit 4288bc8b9372c8eda4552ec6b5a9283ceea889ae ]

Newer versions of bash-completion, like the one shipping on Fedora 45,
moved some core completion scripts, including make's from the completion
to the completion-core folder. As a result, the make completion script
breaks on these systems.

Add the $dir/bash-completion/completions-core to the searched dirs.

Signed-off-by: Gabriele Monaco <gmonaco@redhat.com>
Fixes: eb47ee018173 ("kbuild: add Kbuild bash completion")
Link: https://patch.msgid.link/20261216133055.294981-1-gmonaco@redhat.com
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 scripts/bash-completion/make | 1 +
 1 file changed, 1 insertion(+)

diff --git a/scripts/bash-completion/make b/scripts/bash-completion/make
index 42e8dcead25a9..0dcc6991a7acc 100644
--- a/scripts/bash-completion/make
+++ b/scripts/bash-completion/make
@@ -10,6 +10,7 @@ __kbuild_load_default_make_completion()
 
 	for dir in ${XDG_DATA_DIRS:-/usr/local/share:/usr/share}; do
 	        dirs+=("$dir"/bash-completion/completions)
+	        dirs+=("$dir"/bash-completion/completions-core)
 	done
 	IFS=$ifs
 
-- 
2.53.0



