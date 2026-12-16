Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444535;
	b=a5GxUT4dUTHC6wKn5hETsxBkKpGQ4RkHTvRWHi6uwJTY+uY6Ln4C67XXd0vKu+ebHa0Q
	 EPgidrmV28zsFRMdiVJeNit0VQpmNd4StpK8eo/bYOYqzQMvEdHfmhZB2/LBXk4hEZwGs
	 y1qijtI/3s6kOd7H4sb/iep7vpfmZw/sYtJlTxmZVt8lkKOEPg8VSYrqFvy0IlmOMvmyu
	 sknfjYNIgYVsnO6jkxmzBSj7VMZFGokMjrWgVrXBWulv5ugjvNz4kzGL07UEywD1p2A1t
	 P1JyudSyge2iiapPktLDwyjgeIhmBF2UEuQidhGr544+wqESCQSW/IVqIWBPTtiiBhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444535;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3m8rZhUJwmQNzcouRNf4ARZU4ibq7QFBeTP6ZvrSWVw=;
	b=cy+NYbM4nGXULAdXxBzx/pjXqM9l3vhhhAWhN7e4b2/lhhHkpoOqoVks6akyqC0gleBw
	 doYua2aW39ICYiEjG65DbLM91oYN8XEfr4G1arvW2ytgoBIMNV9iISbrk8zofy/0KiD6P
	 ebuzaIzG0qltZDuTnp8uzGe6fFyiJ48CX1ouS5eVwirFZixq5biwE+MtGtSVbAEt1um3F
	 4YpVYBwGpIeljPV4U4qJyYil9Z2CDKFQbYMbSeIaYKdbE5LWWb6M0Cx57uIbk+3hDTovx
	 z6brfHWecZVU8deoKpOjTK1QVXdvmg+/Lzxzbv7tiF3mMNRIiZt/2omVG+Hs+BBH7eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YFoJWP4E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95351606A339;
	Wed, 16 Dec 2026 18:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YFoJWP4E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8DA41F00936;
	Wed, 16 Dec 2026 18:08:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444535;
	bh=3m8rZhUJwmQNzcouRNf4ARZU4ibq7QFBeTP6ZvrSWVw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YFoJWP4EuCqbz26UGEDqtA3VbgLiS9XQyheSlvyI8BQ1S1EyTHNpLIhDB1FHsKdSR
	 MnZS9f+mIXFbaMBZhBljw5ZYjcJ9U/KVDepHPXH/ymZvNPt9CDW95kuCNVYhshL0Gf
	 CqNBHg7oKzZds47l/eCF/F9na0f0IbMImQ0Ce47M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Adriana Kobylak <anoo@us.ibm.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 143/540] tools/bootconfig: Makefile: Create destination directory
Date: Wed, 16 Dec 2026 15:46:40 +0100
Message-ID: <20261216145250.148550296@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index 566c3e0ee561f..86c14e6fdcf11 100644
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



