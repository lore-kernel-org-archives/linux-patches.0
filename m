Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917027;
	b=v7xNOn6rywks0/aSsMMb2IAMXuWP5zyl11MhcTF3Z3uDyItJ6Tbc9pIYjCXiRoE98pSL
	 +IBj+rWO8nOYvi1dlPZX5+0u22Lhe0NGLbJKOcRdoklQ+qn5TvUYFjqWOPZedM8dynJfc
	 FKVptJ0jUtiJpdr4iTR24q94TA/LI1gt+XFNlJo2EM3/wMmkWZMmhHYgCUM4XSCrsvFt/
	 7Hgd7AidpUxQPoV+oYHkEdjpWlZe8hdL5YSW1p8dvKWP/Ql6pLHWBmzk/8t7O1Gx1a36+
	 22+p/ndUR2rD+et4cdZL0v+ickd7ziM9Hc4BruTDvxcBo9o0e+LCZ0uc3TAiVjz39IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917027;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0/+xC++eAY3WvkijgMuMhLa+e45/FbLimYiJ3F5+A14=;
	b=XFv++FSCItk6B16Db73gktMppANhX6grrAZjLOg+k+BlKsvMuA71p+xwx2+AY5MC3MDt
	 vb7Xlv4ZNPBbuBLL9GI05S+okS5ZsRmkaeBs56Cw+C6ZacadeldJBh8L65epgpC+O/HGH
	 doZ51Kob+OWmkBAOrmwU4ewP01UYaAvr19ZtFFP8e6QC0CoDun0ujqBNT3UGeZxB5pTV8
	 FyCjdb1eE2v3RFL8XSz4V2+034Y8b4Ofuo1zdglcRbgyfDzui0dWyqiMpKnf9WuXSueLN
	 Yq1/dfF7FYIj41P0NEVXFimmlBA/VNy7MADDKHxrRiIQQviOlHWFqZsrCMFYnv9pIow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xeqzl8Q9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C79606A31A;
	Thu, 10 Dec 2026 15:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xeqzl8Q9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F74D1F00A07;
	Thu, 10 Dec 2026 15:37:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917027;
	bh=0/+xC++eAY3WvkijgMuMhLa+e45/FbLimYiJ3F5+A14=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xeqzl8Q9uM8l50dikOzBnw9reh9jRuaMh0ztr3nbWfCblsffjru6zxb2aZsxa4pTS
	 nh5S2I7HQ9Ft9x+o9I5uLUQ838peE/sVKpbDwiRaInkWweuftrltGP2bGzK0luwAUt
	 hY5P20q9cwlzs5y+VawDtpYozZ17T2m4IHDQXgGU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Jun <zhujun2@cmss.chinamobile.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.1 084/443] tools/bootconfig: Reject short reads of configuration data
Date: Thu, 10 Dec 2026 14:34:47 +0100
Message-ID: <20261210134022.208932172@linuxfoundation.org>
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

commit a33ffa8462808547aef24ca557451411d4ce2efc upstream.

load_xbc_fd() places the terminator at the requested size even when
read() returns less. Its initrd caller then computes a checksum over
bytes that were never read, while the plain file callers can parse a
partial configuration. Reject a short read and release the allocated
buffer on both read failure paths.

Link: https://lore.kernel.org/all/20261120061912.98156-1-zhujun2@cmss.chinamobile.com/

Fixes: 950313ebf79c ("tools: bootconfig: Add bootconfig command")
Cc: stable@vger.kernel.org
Signed-off-by: Zhu Jun <zhujun2@cmss.chinamobile.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 tools/bootconfig/main.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -162,8 +162,12 @@ static int load_xbc_fd(int fd, char **bu
 		return -ENOMEM;
 
 	ret = read(fd, *buf, size);
-	if (ret < 0)
-		return -errno;
+	if (ret != size) {
+		ret = ret < 0 ? -errno : -EIO;
+		free(*buf);
+		*buf = NULL;
+		return ret;
+	}
 	(*buf)[size] = '\0';
 
 	return ret;


