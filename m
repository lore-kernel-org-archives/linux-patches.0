Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917030;
	b=F5vhRdlgXfSYyMgJf67W6TyxqBo9xIbQboyeQ7mFzHpPMRds4cC/1YP/guCPhFryr+dT
	 gYq0jpCPOtUjjCN2CCeXP6FBMrzsY058zG0CZY9fGNLYVP7DlS5oiJmMq/Mgigm02HWW+
	 ofIMqK8HD3kW6nghCAjGYP60MEqFxuUuyWWRUbpAtrM4ysX9BTjOERRmAUVE21WPZo24d
	 gPG3X7XiAcCe20X+njzk7Q4fhXwuI0p5SLEVYVTYgO3H4cgpaiUnmeXbGjkj6rZZtWgJS
	 Yps6xB8fN6b+KL1uRVTW8KGz9j10pdfQZD4FnBlY0jEkC4EWFXjGyrAcNWc5UvQA4sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917030;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bLVm2wjh7RzdrwAuPk1b9fajqBhBHMXOKb8/7+Hhbi8=;
	b=vBfvYEE+tzs7bZAkZwdxtNLzrc1492zCcaYTrJE6zygXWI0lsT1pWM74HIraF/UcCr8E
	 rBfGlz9uQBzxw9J708nV/bAkqdNGbcGcY2on5/qdPaVwA0Mfi7DscxrescoFYCygUYmPy
	 3UJFMzcRqu/KWY9aGpAWbxOyVffsiKGlhC7lrPb805J0YLZvOHgLXBjXPoNe8GKbkeLuN
	 CHLQSleLMpN3wLD5ZbDtT4GgB4X3x37ov65Gr5As9sY6OkCvSPtyKcu8lJUl0pScU8myS
	 mtX7idRdmMXt940Kf+eCN14Se6kAyvblx8b5M+3OzCMdg+kvyGCi6nRYatxJezEKj7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RHJN5yyT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31594606A329;
	Thu, 10 Dec 2026 15:37:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RHJN5yyT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7161C1F00A11;
	Thu, 10 Dec 2026 15:37:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917030;
	bh=bLVm2wjh7RzdrwAuPk1b9fajqBhBHMXOKb8/7+Hhbi8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RHJN5yyTR1SyUFBuDrTxNaEsbP19qqcU7sHQ8g40p2hSZhrwlWedXHzAFlNWTVbLd
	 G4ZTQSAqgmc5NbPS6YMIMt2SygtBWYAKl6n5TESydQLbwFNhM7LszXBy/7wV+Ly2bF
	 Kqf+27cvHe3bUCyCoK4N5JQrM/QFjtzSYX8qRWCA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Jun <zhujun2@cmss.chinamobile.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.1 085/443] tools/bootconfig: Report initrd append failures
Date: Thu, 10 Dec 2026 14:34:48 +0100
Message-ID: <20261210134022.236332474@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Zhu Jun <zhujun2@cmss.chinamobile.com>

commit 56bb11fe6aacc7666938e8e6765b44aa0cf1fcdd upstream.

The signed return value of write() is compared against a size_t.
A negative return becomes an unsigned value and bypasses the error
path, so applying a bootconfig can claim success without appending
it. Check for a negative return before comparing the byte count.

Link: https://lore.kernel.org/all/20261120061917.98169-1-zhujun2@cmss.chinamobile.com/

Fixes: a995e6bc0524 ("tools/bootconfig: Fix to check the write failure correctly")
Cc: stable@vger.kernel.org
Signed-off-by: Zhu Jun <zhujun2@cmss.chinamobile.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 tools/bootconfig/main.c |   16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -481,14 +481,16 @@ static int apply_xbc(const char *path, c
 	total_size = p - data;
 
 	ret = write(fd, data, total_size);
-	if (ret < total_size) {
-		if (ret < 0)
-			ret = -errno;
+	if (ret < 0) {
+		ret = -errno;
 		pr_err("Failed to apply a boot config: %d\n", ret);
-		if (ret >= 0)
-			goto out_rollback;
-	} else
-		ret = 0;
+		goto out;
+	}
+	if ((size_t)ret != total_size) {
+		pr_err("Failed to apply a boot config: %d\n", ret);
+		goto out_rollback;
+	}
+	ret = 0;
 
 out:
 	close(fd);


