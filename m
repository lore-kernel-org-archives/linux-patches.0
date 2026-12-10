Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914054;
	b=3ATjBrdpkLSESDo3yYFdVo2W8Vg392zGJfzjUrWf4cVkP9IU0R7+E/Eviw7yCCaxJ+2Q
	 LZGEtiy3OpFPM89kyhzIyujc9phHzTfWKeMmgRzpp8d794K+YtGSxj/xhZiP8xqfGy4OM
	 2KiE/pWX5Wt6KFmuSQOD7oO78j0wm6No7GCpa1XlCg+nTN/b+jqVQx7dEm0IEeFCVjFuL
	 2urpysI424d+sS3xbObMk819SRp7rlswSX9Rh9sh6JUCnM1/clDn92K+shBdMFOxyIMOk
	 ZMotY0532kvEB7xvPD5a/4k30MIBQyLV+KrwhXG1C9bpOz5zjJ/9FDLxPLZbL401g5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914054;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zCcVY5yoVRhpgj2q01jlKx0dV8LDFfkmhWfTfq8ZOsM=;
	b=OimpiQA+pUVrSESvjRx7zu7hNy7YCQOHT192LvO/D24UXRumjRCXv0Qvp/ubEZyUgOgl
	 cpkzko9+ZW+Og6LnvAupUwvSmMWUTNgx8daoN5QPhWTwyAc/67r3aNyndqYaGGbhQwo6f
	 4XBK4m8j6NDxKtXzWZv6K3+4uzwnSrb2JTjh0DF9ahhXUvdapfUbE+2LLCyAHfnrtAQnB
	 KEuZfiF77ceTptUo4Ffj07cQr1YnrgNQD/EFFxzoWnZ8DNy4JV9dwpv7lBDZ89e8h9J+z
	 +hKiydY7sk9w9S3k0TT4CU69+LV2qpFm8aLptHsMpqEXsPfmOuAgg1YiQaKPfBo/HKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=12qX9Tav;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 596ED606A31A;
	Thu, 10 Dec 2026 14:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=12qX9Tav
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFA441F00936;
	Thu, 10 Dec 2026 14:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914054;
	bh=zCcVY5yoVRhpgj2q01jlKx0dV8LDFfkmhWfTfq8ZOsM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=12qX9TavBk/WouIQjaZag2861FC2//lpc/6NAmCwO4I71dq2PKdrcPnidDDzImkWu
	 R+/wuVMC9kjtEnVtFWC9w2VYRwtL5BZX+LmiRExFeOqXzfy8k/NKI9Y1dx6xW0IhZP
	 THKikGUtiSrsqlgPkqFzcI7aDuV3reNbNtDKGPnI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Jun <zhujun2@cmss.chinamobile.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.12 130/592] tools/bootconfig: Report initrd append failures
Date: Thu, 10 Dec 2026 14:33:21 +0100
Message-ID: <20261210134035.737772018@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
@@ -479,14 +479,16 @@ static int apply_xbc(const char *path, c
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


