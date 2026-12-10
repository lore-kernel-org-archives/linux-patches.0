Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911741;
	b=ct5RGFKSZ67sMQe8+LWuDcSBMHpMfDVunVywNd1UZrsvqLLv9QQudIp33WTFShyFAsxU
	 JhNm3siCrM4Qy8LpEHebYJxvPJbT/9NelpMQYbeaKx8OqlUFi00uJ8Qm8lqJP3eQPfIYn
	 WMC6JB3tXdEjC2P4cEC/jsizSeqXPkP8zOL7yexSttznkkfX+enonb3OxYFCWp+XCFmp0
	 YtZ5smmTnJbvz/HuHXI/Fjycy0LgbbgVQ/cUau3+rg0sPImbGIHBuMV3M63UBmw8Hp8c3
	 Cjgx0LdxzZh1wzOlm7E5kbMJ8dVToSnAgfgKnM6+B6VIDkXlWHFu6aS1a9RNzUqomlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911741;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=97Bnw/yEVlwfa04nkk9exroJcPT3m00/enZXFD14qYA=;
	b=sRdDlkI84chjWLy3hw3QASk6tgpqphjbA62vUpBaEr2Ur0ArWheqt80JgrcPT8VLGeQZ
	 oQsAeh9zYLWJ422ikL5pHdA95a+ix3wzM/T3vWq3BHlVTIxGqDv4eASJFtIVkY2YTvdTH
	 Y5WAevUIbFY1XabT6UWGjGdpSMzt+J2z3TieMI/dYBa+AobkLk2tRLFyDtQrwvcEE5RpC
	 yszThOuCkY6Gwl0c7Y1CC9HBCJsf97vGccweDJ3O2/uI/MC2+b+6eX2V75BPMj8ZPAs3p
	 WHs4WuBr0vz4kbLb7SKZwQ1ZI3WagMG9ujDypSNOPFBBC9Jse0/3RtagrbmBFjokuWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EgkkLQdQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A5A606A31D;
	Thu, 10 Dec 2026 14:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EgkkLQdQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4651F1F00A04;
	Thu, 10 Dec 2026 14:09:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911740;
	bh=97Bnw/yEVlwfa04nkk9exroJcPT3m00/enZXFD14qYA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EgkkLQdQ35Fj14++6G67m4gKH7fQRqDb5Duq3n3ia/YE+SL02jCRcKBqLfP6XskQ8
	 MOkkEn6WqbpkzGFTVXwViHc6q+zba59r4bJvel1AVjVP3OR76owjACAq0+0U2vCOA8
	 sQ7QKS4v3xXi/Ji91ihdHgdhuPFs69I3D0TMtcFA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Jun <zhujun2@cmss.chinamobile.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.18 067/588] tools/bootconfig: Reject short reads of configuration data
Date: Thu, 10 Dec 2026 14:32:19 +0100
Message-ID: <20261210134033.765814995@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
@@ -163,8 +163,12 @@ static int load_xbc_fd(int fd, char **bu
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


