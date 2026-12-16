Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440658;
	b=HF+FMqij8+vhvSOLUltnhMJ+KR7mZ5UAxsVDUcMYF5xCDhjqS17o+c4lGdhFGDVj9V9y
	 cvDNkuJeNWfmrRJNGprkOrTVaVLAY7CyUa7ZfjV+77E1OYsjjiQh57Y04qW4IVCp5xn4W
	 cftlq3p/WDE1zIQbkjB5g9X7N2767ZE4NMfHKHAbpnApWmrYQ4nVJGRNXDlQEIYxvF7iV
	 NakhqME5SH5VJf39DA1+0aLnY7nBXDbPSGFCY8n1awPOUEehQj3gLphBQLkTzB5S35yw2
	 ljldjcXNDWZnjsqWqpTzhjQ7XPQSJ8hT4sG/SKiHVW5g8cPYavz+dCORN0nMOcftJOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440658;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gop26MMznd6snKMQzr8B9Ks0zHjbPPFYXtdP0C5Mjro=;
	b=XZTVNw8Bw5iVbQJaUNP5WnbvfMlS8gIhLZAZAncteY5IMOtXO7hbY2mtXfX86HgRBBN2
	 F5g+rEKeOK3w6dlm5XULm5wZUasmc5bt74bXbaILCk6dKK+kk6z3tB51MFOqjmS0J1R8z
	 9pbQpCfsDEgRfi0erB8hWb703o9u4XhOxidBWAFj5xmiWy5mkIiVGK2ZJ5wACoBqVKaBC
	 /3UflHxRPtU+u971MKsEqUbjAaztnkFNj0p3KzGICyla4KugdTLScgrLAOGxQG0t5Y8rw
	 w18JvZzMnwpLvvqP3+wyjHm8BA3CYunxhd5oKxW/oz9H+08SjFkUOsJcE7zfStucrTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QFrBmZzQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2247606A31D;
	Wed, 16 Dec 2026 17:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QFrBmZzQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F57A1F01565;
	Wed, 16 Dec 2026 17:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440657;
	bh=gop26MMznd6snKMQzr8B9Ks0zHjbPPFYXtdP0C5Mjro=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QFrBmZzQTG708sdEKx49NSdq1UEELRy6CVkDNF2unhZOO1H6Sk0UsBkll1bhahx9C
	 9/X8U2h6iztLFIrN8mvHVc6pQ5VO/nVe+z1CYxPLsWum6dydXvC7EBJ1DfuIidYITl
	 yxRyPMctkNOM92Qht8DyvflDRJB+EUXnFm5w186s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 148/747] tools/bootconfig: Reject extra positional operands
Date: Wed, 16 Dec 2026 15:43:38 +0100
Message-ID: <20261216145309.664292795@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index fea5181aac7ae..3afda52355a1f 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -561,6 +561,11 @@ int main(int argc, char **argv)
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



