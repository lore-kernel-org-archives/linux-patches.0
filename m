Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436961;
	b=AEY7acpF5vHxN4s/3hFV4U9x6hdBMBlzFCpT95UKfvLI5HqQz5XDcO4ac1FzOFOAFzsT
	 V8mAchQGYhNlmTVkjcD6hy8dEbr234YSP/X9OHi0gAwQRaUGMnZJi8yvuf8SJSX1F38vZ
	 NbVIU3qRmprt+6LTzrG54objyrZQQ7aXw5FOLGZF77F8ailuPnrXEzzxTadD3b0T7nkeO
	 eS/rOJlJxekUFqRDD7gLV2e/7nc7HTL6AaeK9GJlB5VOdkY6Q3B72om1meb1Ic+eL5lry
	 rNi+1Wdb5t+HS/J+bPvQxS3h6NZ9X9med50FBKb9p8qHRabZ7YIN1Ad4W1nH5wWcDdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436961;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3XvHRSRSDivj9oi17TDrcCB4txDDKzsrvI8pnVb5bIA=;
	b=5TnV8sBF9lYBbzgduRqmqUc419RNRdN29tL+UbDX3xHHj33YbqPgBkMaVKG6qZqQffrX
	 K82v4G4GqokrkRQXxvhOWII1Uv1/P9496clRLNf4xE96EhIq8aO2ZC/VT8WtD/nlHOIGc
	 2JcS1wQ7qHPWtp21F1qiHMORDNjxCpxF4862tNMBAjfpRDErDum9zJTimfw+2nKtzCQN5
	 xMo+TV25XwSV39tdwPifMMBWOl68rQRbKY29UBU7ArDKynGIP4XFx4EgdvLmoDuCz2bAo
	 QWj8peH0x3ASncyNJxCXv+b7f0zHO4mVUpvowdJ5X36y/V/xIRir8dBFPWQkIpuBT6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XRQFPZaa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7474606A31D;
	Wed, 16 Dec 2026 16:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XRQFPZaa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13EE81F01565;
	Wed, 16 Dec 2026 16:02:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436961;
	bh=3XvHRSRSDivj9oi17TDrcCB4txDDKzsrvI8pnVb5bIA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XRQFPZaa4maAgJiJ3t79PHKPUNacj8ZBA+GdK4z5S753b+kz2ogsgUf36o97dHVTD
	 i8yRZHW2cUsP60Q+3GuShEG1aviZwise4y50qJeRxGlWMognRMVGdxFTXdaViipk/m
	 4B3CIXJVTbA9386R9G0dLGLTJLaDo4JGwQPyIzqA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 120/986] tools/bootconfig: Reject extra positional operands
Date: Wed, 16 Dec 2026 15:39:39 +0100
Message-ID: <20261216145332.481003309@linuxfoundation.org>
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
index e14d2e76673f3..e0ae33cf29f44 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -552,6 +552,11 @@ int main(int argc, char **argv)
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
index 32fac19cb383a..f92a73593b691 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -72,6 +72,11 @@ xpass $BOOTCONF -a $TEMPCONF $INITRD
 echo "File size check"
 xpass test $new_size -eq $(wc -c < $INITRD)
 
+echo "Reject an extra positional path"
+xfail $BOOTCONF -l $INITRD $OUTFILE
+xfail $BOOTCONF -a $TEMPCONF $INITRD $OUTFILE
+xfail $BOOTCONF -d $INITRD $OUTFILE
+
 echo "Delete command check"
 xpass $BOOTCONF -d $INITRD
 
-- 
2.53.0



