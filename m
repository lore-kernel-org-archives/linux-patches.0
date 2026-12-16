Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441037;
	b=dCMbG8qk6q3Ccwd1KyLs3RoixEW7Bxa/kkh5qkm4TKgDDFrvzk087y5fztU4BkWaEnsE
	 vSTRY9uktpF48yI9NXM6varhBvbEI7lbOTOMuMjijpw7QSqO1QQbRQPGV/h+Aj5AnlNcu
	 9kD0d01aozMFpTAwGH/hRj9fyvrzTouU0XXDLeldRiO44nKgh9r+zGaBn2Mjn3ay/wGEk
	 +rB310P4gyOvmshZrc/FVML2y6oGjHzLWvr+SKIztUaXDEwHXGWavI+5EtfC2Z7nU+tDO
	 lfmOjQtqdIYqYYNycUBV71cKXxUD4W2+flCETswE5h2GCZEAXmhzMX1fPDSlALe0lgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aZFW86EgRE1ammt7QvHtmF1RhVE9dcq+MQEXKydlho4=;
	b=E249oERAMO/C7DVSEoqg5xthmoHgHy7C4UbW37gZN8AGJDCHtTpssRqbMTTUNwmtudXN
	 Tixm/Y8w61dU4JDctcTgppiWwy9PE3gY6HVyVhZY+PCcMnvkkcSRsQhi6N9boGfXtswzu
	 pjhtLGBcQaaBiLTd4d0vXU61IjBnHJ+YnEK9nZI3DtQKIET27QTaHXJsEkDQSdkqHKsxa
	 jo0qLPtk3hheT7VASIOJlSYfaARJvPTfI8Tk3MRpw9slriwM4MIiz14pKDTrycFzM1LsX
	 CBZtb5DaKzjoc7naGOQcaW9bAZB1VkO/wmhzVxLI02++9Hsgte3p8e/am8o51VOVujw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lMQ9Rftg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A88606A320;
	Wed, 16 Dec 2026 17:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lMQ9Rftg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBDE91F00936;
	Wed, 16 Dec 2026 17:10:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441037;
	bh=aZFW86EgRE1ammt7QvHtmF1RhVE9dcq+MQEXKydlho4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lMQ9Rftg2cf4VCaTxM6uiHgMDHs65cVAalQSLQofyjvN3oGtkrgT9mxetWTJ3leZL
	 zYYcJLtJjDumkh+pvSmobI40dJjDeHJQTj10GGTyCLGWZje9nVpk5+xIMvx8dCHSqa
	 Amt+VTTCQ8F9rFgJCr19cIFBwYFipleMo7XsrH7k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gu Bin <gubin@cmss.chinamobile.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 281/747] tools: gpio: gpio-watch: do not clobber errno on read error
Date: Wed, 16 Dec 2026 15:45:51 +0100
Message-ID: <20261216145313.500533876@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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



