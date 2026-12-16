Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438280;
	b=U2fyUVx/1+ls9K3j69VozgFt/SSgsyv9NYm9TPQvPdMQbP3Dx6IxbmkUWRzxxaxVqjdD
	 DPIcikRfi/MABdZcGlIxfFfBt1gohsHN3Dwq8uQnTNaW1dMIA1WbB8CuQVM/n3SobKQ47
	 zICgKYJt7LS7xY5kRP2qzv3amBCMa518kyLxJG5Z2PMXSJVuPp1sDGBqV6AtWmoG1m6mS
	 P1VosfPwdzKOXMbJpxtnc620LtLSOYhGKA5wXW62pfGYDWc0wOy+yvHmW9sjH2z8PYU8k
	 LG8QGZ3nZe9xemkXQ0+olE7ayOS/Pz2DKbgzP9wBmg6VSop2++mmuXlVPqJ/fBdWBaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438280;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=loNYn/2VKY/GoKd9yjvJfJ33qn0wRhTnpg1Dxvei12M=;
	b=KA0TqIJgByQaYZcla4WllTHTdIYNA4OjWrb37UxjWrvV+mf0Yek5dxC0uUjiCBMju1Qj
	 GU+UOU4/0s9kcBAOFDCVYO6gHcE8JC9DDIzFY3QU6kiibV7q1icxjf+kvSxSnXVCMenpN
	 1Wqd2EK5nddudCBHz3UW8tzXmcqrVV3YAu+rjMPnkZ/ixFdfeiuCLF8omXw1sCulYfdUn
	 s9utUx5gDXMsTfxLXAGtSJnbaE9Y6N7m1DMwF3Fqip157W+EQQySyYgFkgU2uqt+/R0zi
	 WkQ9iR5RxlOoRnd3z9C5t0dcOtXraui+Y5vLzvhjw5dbqA5oDvPPMEs04FDUyIcvHlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WZCKzUxU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA280606A31D;
	Wed, 16 Dec 2026 16:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WZCKzUxU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 499C61F00936;
	Wed, 16 Dec 2026 16:24:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438279;
	bh=loNYn/2VKY/GoKd9yjvJfJ33qn0wRhTnpg1Dxvei12M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WZCKzUxU5+b0M6epjDhhJCt7AwkleeoneLWv790pENh0q54A6IfP0TsKNCqfBd/4f
	 eF/3VnMDeDubhJt0QJcvSZs57jH6+fzoe1a6rCkg6gkx7xr6I9BKkp8VMK2eEBEqbO
	 SFV1J+8GJ1Vn9S1awO4O8fispzj2R1zIVcn1/YIc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gu Bin <gubin@cmss.chinamobile.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 286/986] tools: gpio: gpio-watch: do not clobber errno on read error
Date: Wed, 16 Dec 2026 15:42:25 +0100
Message-ID: <20261216145336.196472666@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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



