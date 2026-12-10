Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915651;
	b=WfOnNsKR84bGPYJHTuaXUiUTLRSOaxXif9p+EvUvFEBk1VN7maLlI+v0WmWdRzeTDeUw
	 7QtgVAOVpwpmmlusteM911kWm3OALjLgOWPQTvILkPtvQJKmL1IXnaurmDEEd7vo7/XWE
	 VU1zSogXTsVg7sHyNdy0I/2exjgB1MhaxfeVzGhFXdE5HrmWP3S7WkZWWthEWCjmSDXAJ
	 /N2Y1ifjMQBIJuLoG//ywBeZunLmXVAK07nqpsm3oTXK0X/uOHK5zqtA1dwJij0o34WFA
	 SeqLgPHloX/q/CMJrRIJtWCcSLtuBOzVvIr9u3fU8Lcv6n19qwhvkWasUvlT8oMh9rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915651;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2CweLOz3oGxom8KVXitqlGmL3r7d0Rjj6gd83jVAsXA=;
	b=YncoLPBC9mBjGZ7n1yuBm4+Hzn3T5hae6Zth6jwELTk7CsfLpplEgZieVzUa2krcpITJ
	 VIDD54IfeiqkYBbQU6a4C7o9c9BfK7OHM712GmCsNCop1kA2VupW5v02DWM4QhxuMGKPv
	 WYI3oCRrRYlfDUgM4GsYl2Xx/uVwUaeqd8q3TPDc28npkEtTRs2M6u+n6WUBsa2I0Hs8R
	 w5eLsvkBbK75LhFflNzesKnBo/6aiG6vuIJ9Ht+T2No2GMJM4P54+AqKn8rac+VHmYXhc
	 PfVrPWbQx740TQrF6x/t/DxAmHlnnqz2hTtqZockIsfKDQbt/oMNKqetROmg+Y4qvXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="GeNwK/lN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561C8606A31D;
	Thu, 10 Dec 2026 15:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GeNwK/lN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BBED1F0092B;
	Thu, 10 Dec 2026 15:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915651;
	bh=2CweLOz3oGxom8KVXitqlGmL3r7d0Rjj6gd83jVAsXA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GeNwK/lNuIDVGSBvjJ4wnk8w9HlN3V0gy/1/MVqHJ6VivB2QnGZpzf/EradRGauID
	 GSKqc9LOtTRiWlQ5eHUCcu8U0zgAXxTAp79F3kHy0RLxXv2HXqjjYH0p2cI8pnF8TF
	 tdgJJtCJtSG9oWbxzEQPcfSV+mBUCMXjpVcKZiak=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Jun <zhujun2@cmss.chinamobile.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.6 110/502] tools/bootconfig: Reject short reads of configuration data
Date: Thu, 10 Dec 2026 14:34:18 +0100
Message-ID: <20261210134026.127864935@linuxfoundation.org>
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


