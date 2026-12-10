Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910259;
	b=yRt04nF5/gdn6tdwKMWX/xPAhl+HL9iN4J0rFd61AckY2LfRovp7G5Hd77ntj7XJa4tE
	 otiaY0WuG3vEVK/hMzWP9f4oH5i4vdQ84BtNeZ5ZXWPcgZCw0ddPamgONXOruvuXzfDTI
	 KqeNszGy7FO2ySomMyhMBTaKvKYfP5u5wWGhnLkQl8tbT6VqcE3O2ObXeL+MI2Rcz3S2/
	 RCWyo+Jvn2s6vnK3i1qpDstJLZYQKmMm8dUfZmB7qe1GkogBhmD6PY1R9RaVqzQWqb4Lo
	 2EHjDlOFw44vSwzFGE1md/4j2hH+naxxr/IQ7pi0IztigcQuVtmFt5QpHmaSu2/SnwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910259;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0HZgSo1nrH5iG30rs/HSiXorTNMo8yyKawdKJXl9MG8=;
	b=29Q9qW/01axpldKwMF93oqqT3TqAnTElKQWpUKv72CuzLhK4iYonmiylJZzbWrgHL50W
	 rSqxOpz7ajue3uLxc64SnYnH/4lIDV1+JeoXM7n404vALtdF+ofxrVJtg+1OUGg/oKM+m
	 uhMHbY6Y3/hz+AcrfpKU4asAN4JuKyKngaDDNB1GM4NjRQr5X5Wa/7czA9J5+4ksl8+Vc
	 o18LE+ekWd+Dc4fQn9idAGO1C1F1XzddCP1lwBN7R6njAFMiMC+3h4odLyMZXqtWccqMd
	 7ekScfRSweZ5Bl8wNAO7l8KUKuG602fbvE7HQM04WrDY8FAbq3s6uoon+hgR4o92tlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tKNU39lh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF38B606A327;
	Thu, 10 Dec 2026 13:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tKNU39lh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E59B1F0092B;
	Thu, 10 Dec 2026 13:44:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910259;
	bh=0HZgSo1nrH5iG30rs/HSiXorTNMo8yyKawdKJXl9MG8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tKNU39lh3vwdcKgFYg+hyIelY5+Dd/lMHYVqFwm8lXUkMnraLR4q1rYjvOH5t1W8s
	 d+mOU/MLzsSFCdFXKcDHZiL6wFw9Foud+cZJsexif1rKNypA2uuQFfsJSHwv5G8Hle
	 pvfSGZMNbuHltBqtDEe2NDPBDqrJ+4oqL1H7uSQs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Jun <zhujun2@cmss.chinamobile.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 7.3 050/509] tools/bootconfig: Report initrd append failures
Date: Thu, 10 Dec 2026 14:33:17 +0100
Message-ID: <20261210134024.617466478@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -521,14 +521,16 @@ static int apply_xbc(const char *path, c
 	total_size = size + BOOTCONFIG_FOOTER_SIZE;
 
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


