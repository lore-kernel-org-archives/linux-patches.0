Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433715;
	b=Cp0/3kxoIe3SUQostOI8qEfMfCoFYfTB8Tzwtkn65XbSciOxHRCdR4IqMEIZyl6RMxMN
	 dOqLPVOx/7cKXbt5Mi2H/BNahzxuARKYbibJ+7JyHregh4UDd4HbkrI2THoKjWSziMdEt
	 Pk6j65tgDUjLM4CLU0CLPlRC7UWpy4Rnb9B3Nra5BenNxuDta00oqhC9WXCw327tvwo5O
	 4MggXCxm5+TQ87zcbvjqw7i/+kLWhSX7RfOd+Vl5DlFdOWwDe1GM9yoIBDZ3DaWVQ6jEx
	 sPA5i7T/pR1qcLwNo8EVsGoOLJdPFwKhNS9FJBdMER1M2CuwnroNFv4IjqC/Y64DdJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433715;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HSoYoHNNStQc8vvKvq5kMYwxcAPUoeOMTf+E4V0oYys=;
	b=eOiFqDzY+K4VTr9cQWskvEHHOdZSpawpEmK8a2NYU9E5enI59QuqSVPXwzZAkVNnVmPv
	 3TUa7qOuZt4CblD7fwYbUd7aNbIAnHuqAMajKjLdkKGxNmwkCRb61zADwN+YFl88I8PzL
	 RDFNEYacbRGc9/MlLcCxV9JnywuboimmIvm4D8ekLvmK/yVsT7MN8avsAWW3K689Y+E70
	 EWRLaVgU1DsvBrsKlMnJTnmW8d08rQYKNZ0ZPbwgHmND/tFFJ2wXlgotJQ2WOUSBWA8kr
	 kUBb+Bs5ReSz0M4QkF503owwNUdkSPFTxDG3lWjFYpCh/3ISFyQlPPbPlqNLnhDGdnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ib+Q2pnC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A07D606A31D;
	Wed, 16 Dec 2026 15:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ib+Q2pnC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BB101F00936;
	Wed, 16 Dec 2026 15:08:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433715;
	bh=HSoYoHNNStQc8vvKvq5kMYwxcAPUoeOMTf+E4V0oYys=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ib+Q2pnCEKCisGLwQOeHST4NdQlDuseBJFcW5GFrGt5ze8Xn6olNtrNU+kFn/a0dp
	 zdB+eY7u8lViuNTqwWCMo14qt7z2nNsMze2rSd20QwzYQxplEoQ6X/Ty4lauVTTnSF
	 xZHC2WgLrhjllHSUArQ14jLazvO4mejR66SNKUBM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gu Bin <gubin@cmss.chinamobile.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0303/1124] tools: gpio: gpio-watch: do not clobber errno on read error
Date: Wed, 16 Dec 2026 15:40:44 +0100
Message-ID: <20261216145350.042997462@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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



