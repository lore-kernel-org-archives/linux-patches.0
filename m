Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914051;
	b=GlktUDdvN+8qIabYkyy28eSDuRKH36YY+obrwtRt8oaeoStliv+k2oCZDjz9K8rmJ3VB
	 KYxbZmdvAXqG4RtSb2uvlZKkkm6NGUWwEYUdn3OWnJoc2GSC21XZqElROJsRTw+KC+08a
	 kT8ZSVR16YBFSZ5R416HLnt8pVi1Jrr38tJNz+t9i8oUHwTI4hLswmzCPf0+N4TFcFA/z
	 jEmZoZxwFNlzXx8lI74lQQaXvzTUgzIs1Pb4J6k086E8++lJvGNZ6pig1xKOTiOU4BC7t
	 HG1qKoIn8flA5hBLlr/qtc1MunMLSJ+JDqwuve9cLKNGxmZ5zcYGTt0hGDhLbgNfbbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914051;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oPJLa4DRINDiF7DsHbhaY77ncDu06cufTWE7ZIKbHhQ=;
	b=02Cn1TO1m3PEHXxHJrFTOFSvtHnKYl6DjzsZqc7Rb+FVbYIebSsOztHKIBd9g1BIz51k
	 9dlx1z3aalf6apzVV9SwSSQ5GmL9MkIRic2PuQfW3/sTUnwHRIQvemNc/v+NHRcywWlMP
	 /B0JvHYCT7Ox8ediainiFVjn3kmSTmRiW7lTjKmCCqFrot7begYN2svLsA3xhsGs8TN0J
	 tnR77iNQjY7PgD9arZ1qM71e95U8oCMRqMJ/Lj+Lk0iGTmS3LnxGNRS5JsNR0XAxqKzOw
	 r/t9x3TaQkEHTdI01F/M52csNNxL4JIOJ9ph999/ZUWKKyTk9fbl+6ArqpAMDoxaIWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q2yD+lLd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3C4606A31A;
	Thu, 10 Dec 2026 14:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q2yD+lLd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F24511F00936;
	Thu, 10 Dec 2026 14:47:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914051;
	bh=oPJLa4DRINDiF7DsHbhaY77ncDu06cufTWE7ZIKbHhQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q2yD+lLdaDeGIDJbi2oADopnV9ZYQDRcni+HUjuuPutYUACmgBnyVRiH8lAYoHg4O
	 qBpbIu97eqAjMmk7+6sYWutDV7EuUbK9pXGYkBCfX5RL2ogjq/+mtlyErl1IFt4dzf
	 XJ59h6skKy4QbYQHe98DqcQkBnUcyoxEyM8MpSKs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Jun <zhujun2@cmss.chinamobile.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.12 129/592] tools/bootconfig: Reject short reads of configuration data
Date: Thu, 10 Dec 2026 14:33:20 +0100
Message-ID: <20261210134035.710898366@linuxfoundation.org>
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


