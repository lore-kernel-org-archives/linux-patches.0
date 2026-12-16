Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444448;
	b=1SOUZRkieFZlEgDOZjiOF7pRGceNhXWaro2qOvP0kSYnPk6Yv1/UFG7QfOKNdAY+Cy6X
	 c3j1i2faOsJundL0cST5wz9+7iNIgkpE01uyM26SIF/sqnf69cI8IMkANnzacphe8SskC
	 U5kp3OejAkEyTL8bRfBdRj/kg2J9HrbP2WQYGHvk0PnZPWMMvzUf4kPJd2dNu2W0RjSj0
	 piEvOiZnNs35P8TJAUOv3j4QWXXdxP8T99VCWF2ddMjUwR6en+irKNDI51rC+pPgUJmvT
	 A7YM9AEe+xRyiNTelT0v+YSQzBCQ1nXEMEM0yq38fHwI+kAPeifvYgHb1xPedKOZM2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444448;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FbcDAiitCPy2FMKBBo0fD4sdYLQNskf0S2BACkZXZ4I=;
	b=T5XwclmAIG5/VFTMtugiRl8BLj61+VNxopS0sWo6p3XS46dOocl2QfnCPYqfMoOH6sMV
	 jLj6yaPRPnFAbsFMR2mv1jxuLNWREejH93zz45y10ph+JLM50pJsF3/RT8kvm4ZqTr2xF
	 a/eN1LT4r6qmERiRs9FoAFy7UlBGkpIwbbip67Q4RSbazYJzAyrffiRK90uRZ+kJnG0mc
	 axyMf/nuU7VG3a0xCnl5YOZ5pJIXO9iOGwddjrQ+i8+9PIPBMSX/miAAhWzfScNgG1NsL
	 2vE9c6yOTf5eTcy5hcYLUuv+rfxxMV7VeutVlNJ9hzqdbaRUatHaexDVLjA3Rkx1shQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hHdD+ZuN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA55606A33C;
	Wed, 16 Dec 2026 18:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hHdD+ZuN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E570C1F00936;
	Wed, 16 Dec 2026 18:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444447;
	bh=FbcDAiitCPy2FMKBBo0fD4sdYLQNskf0S2BACkZXZ4I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hHdD+ZuNsVUI24jSbuCb7g70jAS/XeixbZnV7jZI5jf24nN3aZC6VXwIm8ZuRiWmG
	 tCoIprNAY54T21j+qdmAl24B+1GgZzWiyDSGSATzpn0esFyCeCTAbVgwROJ+nx/eu9
	 fvfYoNnh7LMrbb/QlWaGsOl+Wm7XNvNofwjjgg04=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 111/540] tools/bootconfig: Reject extra positional operands
Date: Wed, 16 Dec 2026 15:46:08 +0100
Message-ID: <20261216145249.108709792@linuxfoundation.org>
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

From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>

[ Upstream commit 2e0832921f48605fc64fc526fb7173cbde7bae9e ]

The bootconfig CLI accepts one input path but only checks whether a path
is missing. Commands with several operands act on the first one and can
report successful completion. For example, bootconfig -d first.img
second.img removes bootconfig from only the first image and exits zero.

Reject surplus operands before calling the command handler. Add tests
for list, apply and delete with an extra path.

Link: https://lore.kernel.org/all/6e1358cefd6ed85c1c264cfbe195b913a8a0aca1.1795650002.git.edumucelli@gmail.com/

Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/bootconfig/main.c             | 5 +++++
 tools/bootconfig/test-bootconfig.sh | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
index 8385e93fa9955..27b47f48a76cb 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -563,6 +563,11 @@ int main(int argc, char **argv)
 		return usage();
 	}
 
+	if (argc - optind > 1) {
+		pr_err("Error: Specify only one input path.\n");
+		return usage();
+	}
+
 	path = argv[optind];
 
 	if (apply)
diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
index 3d1e5c38ed70f..2bb5286575432 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -72,6 +72,11 @@ xpass $BOOTCONF -a $TEMPCONF $INITRD
 echo "File size check"
 xpass test $new_size -eq $(stat -c %s $INITRD)
 
+echo "Reject an extra positional path"
+xfail $BOOTCONF -l $INITRD $OUTFILE
+xfail $BOOTCONF -a $TEMPCONF $INITRD $OUTFILE
+xfail $BOOTCONF -d $INITRD $OUTFILE
+
 echo "Delete command check"
 xpass $BOOTCONF -d $INITRD
 
-- 
2.53.0



