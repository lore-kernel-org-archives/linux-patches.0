Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870082;
	b=kn/TXMNM8nL1UODFGHccYXm2ASkfnhBSrwJDGDexKoLgBhXTdUGdN8utrTPMLizAK9Yx
	 PnTURYapzrrfpv2+EBP/KngGt4P5Y/WWQr5i2IBz8jlhwIc2Llbafb8f7oFYhjN4gdwBv
	 RfdZHHhNSyNQb5XuU0JkHXx6osvvrN4JyvgX9S1D87inO4GYGJT5ZPhqmxnFycgh8kPKz
	 CEDn1aRiyyqDNXDv3+X1IWuT+lRhTUWnMGc4Dwh3aSYHxeXGsUd5LPR1keG1Sw6fYSoQv
	 NhAsyfPcYwt4t7b5DdV/cJ6XHt6mORe6RcpjwTpTbv6W1j4h6lzl/wFoS40WPC+PeZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870082;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JxrgeRrjG8nL2NXUQcchtdxaCR4Y69+thUGHCCXTZ94=;
	b=AmmzYdEvxRfqg+Dtu9ZQfPeiTvEU2l2PHnJXULKUXbQj7U6avjZf0Wg/wfpx1GdgueI2
	 faddwrBIo+P9PWNF8Wp0bmyIoOEVLxrJ35r9+TFKduUa5CbobbiOBTq8YGbZ9dfjdQj2J
	 AdJOs360F15khoqsSfLr/TrLnpv5K6sTT5aaS+rgTKTz0Kdf17LzLbrupujc/petLokE5
	 V5KCL8vdjpvJASt0ehEHlgnLvzLQ9qt1UTuOjeyx0fSLYBJyFAbbKiqv68UHRLIa5XeeS
	 T55tzF9EojBJstQm7SgLoiP+GCOMy+RLJIpIuKOyWk83nYF1VBifC2G9zKFQAkm+90w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fV4hqGne;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89702606A338;
	Mon, 21 Dec 2026 16:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fV4hqGne
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1D41F000DB;
	Mon, 21 Dec 2026 16:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870082;
	bh=JxrgeRrjG8nL2NXUQcchtdxaCR4Y69+thUGHCCXTZ94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fV4hqGneDen5v6J0nbIZ5irukH4FkJTmf5nyfPlZqLRcttLsfsv4orBdoOA25zNGJ
	 3dvRvxaJdIj8MyqHjjeRDZkBlOio5n7brjPsGvzlBsjE996P8NgGniw8QnOZhhFEv1
	 PezJDV+eMIfwJwu4J5QcgK//aBLW7XIKwpZ/OjME=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gabriele Monaco <gmonaco@redhat.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 294/336] kbuild: fix bash-completion for make on newer versions
Date: Mon, 21 Dec 2026 16:53:55 +0100
Message-ID: <20261221155110.208282643@linuxfoundation.org>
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



