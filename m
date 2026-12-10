Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915654;
	b=AAW1UHqUN39wTahikINOQigrcQhZGKloUKyirdhKAtbxoVsXV0mMWm2B27S4tM9r9tkx
	 8eDApDkNlo7vc06sTuweVI1qcG6lFOlnxT0sZ2uH4zC89kMUtYNqzjz2r/mBnj4p86aZI
	 rGK7RS/U0zgg5mDutnmMGBofp1pEEvVO+kVves79Mdycvnt/Feucu03tL1682k8Ut7J6g
	 OHMU7dVpqDBNMSySQpa5YnU1HIhbXfC35L8IIJpujoKmQdosdXM2LNbWcomwrHUEJWU4T
	 k5cs99TdcRS2mgMBhknSVqVRVIa+Es9DP2lPYGmYU4UqQ5S/+nnDorQqbyM489zYc8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915654;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1ak5n2ClGPJtG0e+YgQMP3D8D65FhNApR7d1FWRn0EI=;
	b=KIui9D2uk9j1maYV27+u0ZQbZQfFuGGy7EVPuNVStqRP0WTsUMTZtNaC27d5UC1iUU6g
	 qduhy1Emd7/j+30x6AjsRn8/U1NNhN2d+9I8eJmFwD0v9S+6eqenUdlsCAcLiCcVhl07Y
	 Ccf3rcWa/JNqIG91wr9mWWs0EmnZlmtzybrHsmDON/1NPukUiAHkt+4Y0LrUOcoHU63gu
	 ZKSbRB3/dVYPrkeFr0A3iKkEFSjtN8Hmfkc8YnFPWrlv+d7QBDFSE2vupmgMrT6ojhaYL
	 cl74whZhf4alfITefzV1ZUYhcJ8pBSnwqSQqhymI3f3dIHUSfMHDnD4SF0vTHjWZwGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rhf6sMmx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AAA0606A31D;
	Thu, 10 Dec 2026 15:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rhf6sMmx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F1961F0092B;
	Thu, 10 Dec 2026 15:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915654;
	bh=1ak5n2ClGPJtG0e+YgQMP3D8D65FhNApR7d1FWRn0EI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rhf6sMmxtiny7uYNw/W176XiFhrcPKIM4wEIh1d8oTyGWlidQjD66koc+Qio6BhAh
	 iqACl3ivgmp5cdwYqOksToFEzcJQZqHJUK1fYuFg79tIQ1pJ42urPaMh8OSU8ufhsC
	 YPXVXw34nEJ6zwuAqUO/oKhiTLEG9JiVU9MdTVX4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Jun <zhujun2@cmss.chinamobile.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.6 111/502] tools/bootconfig: Report initrd append failures
Date: Thu, 10 Dec 2026 14:34:19 +0100
Message-ID: <20261210134026.154826042@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


