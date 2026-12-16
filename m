Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444725;
	b=23bAR+CGc3h/7WgKrLdcWehWbQaqdXXjpG/mmZ/jjuJg6PNHF+4a6mWnB2GL9bx84KJE
	 01TAloqEWpmNcB4dw8HAOKq1Aefz7fJ6sNeqgQk9vsmq22iTrN/0YRLR427uhwShZzENc
	 MQALqUi3mNzL5hLXki599kZeiTS1ntFovGqYIxG5NhI7pCJbGmNCm4ACYGSI9Jw7zhpdM
	 MhhOCL84ruw1dJk+3S9Erw0YS7EIpeLATHxoi9XCCqd74CdpEYjMm61K/2eNKJ5gn/3Xw
	 aSUjD8DQJTBMYKiktqpw+6PvipGC6eIzTanrCgGTee72u1CnRM/UkyVIRcqCtO4dUVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444725;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mc/Kdmuuy6Z46ByGxHC0z/xROcZ5aTqzHZxkLapCCUE=;
	b=HfGh5J1Frx5MrHQpYDORVkm0Hf4g64z7wbPL28JRYQQYubHkCcaZsQ5OP34i3ktloMfE
	 5zMrdiDJ/PUyzXA87Hv5UUXF0FHaG/75/qfndgoByOwbUMMWeGPOkiiSDvxThPDusBGeT
	 4k6DJU5vfOSP7v2y5u6bBNqGi7VEdaliWENgPxX1QY3mxcXx2Gr/Ob5U/nHji526Ixd3D
	 NA+D/cScxYilFjPV9y68BvgiCXXsTSNMpk6K/ZJ9rs6fqFn8QncMegkNavvvvgiSd6K+m
	 QuTT1rwaKMq6dQS6wSzg5huV6FwmVAIz1VZcovb3l9gBtS7rKY1+r09QeP31MF4U7mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z+VVdRP9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF257606A33F;
	Wed, 16 Dec 2026 18:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z+VVdRP9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16F1D1F01568;
	Wed, 16 Dec 2026 18:12:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444725;
	bh=Mc/Kdmuuy6Z46ByGxHC0z/xROcZ5aTqzHZxkLapCCUE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z+VVdRP9ydcODu6bkeACjvME17XyUdJldEcuqEtz9vZWiARX3kfUnJpAXqGatetcT
	 732ptIT0BNsr+P7vtjoPBqV1/CodZ7c9xPb/Xy37gnPCr+GDNxwW/hzaei4SaWlyz/
	 vJMMVGBtSWHsoZtEssgSE5HsPhcFZfz2huXis5Eo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gu Bin <gubin@cmss.chinamobile.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 202/540] tools: gpio: gpio-watch: do not clobber errno on read error
Date: Wed, 16 Dec 2026 15:47:39 +0100
Message-ID: <20261216145251.774367423@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Gu Bin <gubin@cmss.chinamobile.com>

[ Upstream commit 845dbb71d620c8f76ed63fa2cd25008194ad3426 ]

gpio-watch reads line change events from a gpiochip character device
and reports a read() error or short read with perror(), which prints
strerror(errno).  If read() fails, say with EINTR, the inner

	if (rd != sizeof(chg))
		errno = EIO;

replaces the real errno with EIO, so the message always reports
"Input/output error" instead of the actual cause.

Only synthesize EIO for short reads (rd >= 0), keeping the errno
that read() set when it failed.

Fixes: 33f0c47b8fb4 ("tools: gpio: implement gpio-watch")
Signed-off-by: Gu Bin <gubin@cmss.chinamobile.com>
Link: https://patch.msgid.link/20261113035723.2215-1-gubin@cmss.chinamobile.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/gpio/gpio-watch.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/gpio/gpio-watch.c b/tools/gpio/gpio-watch.c
index 41e76d2441922..e7733cedcf0d6 100644
--- a/tools/gpio/gpio-watch.c
+++ b/tools/gpio/gpio-watch.c
@@ -64,7 +64,7 @@ int main(int argc, char **argv)
 			memset(&chg, 0, sizeof(chg));
 			rd = read(pfd.fd, &chg, sizeof(chg));
 			if (rd < 0 || rd != sizeof(chg)) {
-				if (rd != sizeof(chg))
+				if (rd >= 0 && rd != sizeof(chg))
 					errno = EIO;
 
 				perror("error reading line change event");
-- 
2.53.0



