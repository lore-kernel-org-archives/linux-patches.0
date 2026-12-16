Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437984;
	b=beH2cGykEaTkI4FjSgG68YXIqge7LgoY3b0G3aVXa6v1Or7afSwlTUFih6RJDCMOyDvn
	 SZj/S9T2odHVvIhgpMvoQet00gOH5RopEdR2SKns1KXuRFEr5DhvwrpQMeb5ulym5UtW/
	 fZc1ROEt4gB6bDpwypYQ2/kiUofA03oegvbSh7+xSFTC82VTzvDKreXjGdBg8Rz9L7SyN
	 Ar78vnvFh3+8A0o+6JDp26D26nHZ46WKrklsiifR7vu52va25OU+K37cZi2gkn9Q0xSwJ
	 Lwk3Jk/bEtg2weD8FTj6QkhjR42hWLxzMYIwCBL4eo61730ZCnuNPUQNJBmeH7xjJQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437984;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m2mlJALPHxQgvZlsZSFjH+kCzZ3LiyVL41zDgDFsNq8=;
	b=aBtDg1s/X/ahAQNAYqOK/SkE9p7Q6SksFEwJ6V7odWv+rq66zHjD46PqY13ejKmaILQD
	 FkEIIoteu1hkcl3a083p6/LOrKh4UrOCSXJ5m+36YnZ1OrgOFaxEKFEoQQlQTd4OaDx2K
	 8z8wXnp7tW+XRY9fX6N/ksjXZnLI1+fVRrFEmCeJWePbENNxDvOokqr8zef6EL7UKfGkx
	 qhP4/jwBoQZo2iiy8euMVvS32TjmQpzggTsLoYRvFfqgnCgqRlWDNJseBl6RxyzSxnIaS
	 K/wjbLZt377x2WoFZVfsZbAZM3EinWxwtaMA6y+fxWm9KX5h2hqoCDKpPG1PfKnYPhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=15BXIXPZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18CE4606A320;
	Wed, 16 Dec 2026 16:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=15BXIXPZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 698241F00936;
	Wed, 16 Dec 2026 16:19:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437983;
	bh=m2mlJALPHxQgvZlsZSFjH+kCzZ3LiyVL41zDgDFsNq8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=15BXIXPZofJaMtDXPwxSeuXsZ2mkqOUqzghvf0nVl9Y9np/+o+iC4S+eKtiIOshSz
	 jGMfblP37hb5kRgkUVXv/ZosTOQ6eA3HpzbRWRyQ7Nozhn7fAL8U93dxvFSf0vcyHr
	 aiJMiRGguYZ2r2nUPzDC7TVCaIf6/9x+n0COIyqU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Adriana Kobylak <anoo@us.ibm.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 179/986] tools/bootconfig: Makefile: Create destination directory
Date: Wed, 16 Dec 2026 15:40:38 +0100
Message-ID: <20261216145333.810322030@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Adriana Kobylak <anoo@us.ibm.com>

[ Upstream commit 8a0224da5f808694b1fd0d00e26f0c8dcad179b5 ]

The DESTDIR path may not be available to the caller, such as
when compiling the bootconfig tool from a Yocto native recipe. If
the parent directory exists but bindir does not, install instead
creates an executable file named after the directory.

Create the destination directory before installing bootconfig.

Link: https://lore.kernel.org/all/59a5d7371b55a65e09b53273c283c51327d4cd5c.1796744114.git.edumucelli@gmail.com/

Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
Link: https://lore.kernel.org/lkml/1584373766-3509-1-git-send-email-anoo@linux.ibm.com/
Signed-off-by: Adriana Kobylak <anoo@us.ibm.com>
Acked-by: Masami Hiramatsu <mhiramat@kernel.org>
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/bootconfig/Makefile | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/bootconfig/Makefile b/tools/bootconfig/Makefile
index 90eb47c9d8de6..d87eeed6f91ca 100644
--- a/tools/bootconfig/Makefile
+++ b/tools/bootconfig/Makefile
@@ -24,6 +24,7 @@ test: $(ALL_PROGRAMS) test-bootconfig.sh
 	./test-bootconfig.sh $(OUTPUT)
 
 install: $(ALL_PROGRAMS)
+	install -d $(DESTDIR)$(bindir)
 	install $(OUTPUT)bootconfig $(DESTDIR)$(bindir)
 
 clean:
-- 
2.53.0



