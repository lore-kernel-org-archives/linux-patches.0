Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442951;
	b=CtpiqrR6Q9UJ6Dp0e9uLZ1lx/GPmv/hmgkUBVnGpyotmbyjWDSkFZxmmaVQqeQTWuYXy
	 kIgQORkFBLEBe6hpvaDpszCqo55P9XlN8YK4zq+epSD+1TXmX1XpmmIByTmR/OW1XaQJE
	 ox9sP8b0GKOlaNrjXUkxVoaG/k5G5d2aTi6UmIp+ug+JgfOi+ETd8mC3//0vxXqUP4kP9
	 BgrVRuPLHVdQUz0tKcftmTBnS9n2xvvA5mThCkwP+JJ7ITMU1ddectCvKpl4G6GfKxDka
	 Clgb6+ijiRaLzBzK8JiSyDAfU0N7FXp/nOZs/MNO5jo5AT8zCsSEyS76O7vNpyfF9hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442951;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WS17XHukslh8eMWI7rQ2V7iyEecgq1rblzDl6fQA31w=;
	b=P3rK2eln9ZZiZMCQ+3TDTQpCnZTAvZMQg8MQOti3iK/hlBeEB0cCKjgipgWcuVDnkBYM
	 5mU2covFG2dCvfETUfWsysWCNldbylo2UWf0H25AARJ0FwR561PI/ymOkcrTQCrTu+Lir
	 JJI8gixOFeir81xnGGgRBH+nBr5fjqu+nAUs8uKGeuhs2E2NgkiPozGmgg6+Eh9SdudjJ
	 gCAT8U+riu2z6B3DVuYNv0XK26DCuH5szS7eCFnhvUon34Gyg6fJQ5hW09WxF4IJbOArU
	 9ABQMh4OPOZjOXvWdprJdZZ75AxohbWFn83/rWg2X39TbPNrE8b1SIMxC3VrZNahn3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eHPLfVRc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E07606A31D;
	Wed, 16 Dec 2026 17:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eHPLfVRc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16C7B1F00936;
	Wed, 16 Dec 2026 17:42:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442951;
	bh=WS17XHukslh8eMWI7rQ2V7iyEecgq1rblzDl6fQA31w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eHPLfVRcuoEEojBK8iPNliLp5NJCqGgPb4K0H2PCciuqWYcUIpfM+lP72QItytsww
	 LPH0FtyDt7phAMYsHNK6Z4IBeEKfV8fTEcEKgNPMZEKrqFxFjuLolq5MojyC2v3ZvK
	 cfHn9kXk/RfOOKhgW/aPNr7DG+InU3WPCpDOPqdU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gu Bin <gubin@cmss.chinamobile.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 219/631] tools: gpio: gpio-watch: do not clobber errno on read error
Date: Wed, 16 Dec 2026 15:46:35 +0100
Message-ID: <20261216145259.944914874@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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



