Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383243;
	b=TlE/2srYz6l/yjIZ9VTy0o3cqOQH4UT7VMyXb+FC5qjsZ5V0rZ0cYMJ6k7YEXcvHPKjL
	 D/cqEAEU/IkQrTXAy4dXxQyxwppF46abgKMcmt9WN0RRyMVCJed0OumFzX2aY/qlNZLnn
	 5iC5KYQ0yN4KxHl5mYq43euhqLUp4Mpp51ksskXTCKWvngol1mk1/7bs+NCYFQd4XsqoS
	 yKSxuX2F0VzIgsRINQv5x3EQCvGhA2c8wGVi4KDJR6DGDuroh4H5GmecOq5dCi0QuCC8x
	 Urh4BpsJO6+JW6jl1ZVmSlGy0i5zo+QGAE1vqOtiY/y7SwJE8dt6YuJ4qech25Z4+aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383243;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3bbbsOcmKYNcZ0L67lOQGSQfaQ+ehTaIoOgAe+9AtCs=;
	b=MqALE0kCNcuMjzzWmHWstbGRzxnOtZEo1UTRZ9yFuVE+tmNP5QNFfsirNOeQt3u8zUJ9
	 ljKbfvt5KJp0DvyL0jWpukqRrkCWLt3YL3ANCn6VwLlE02Vs52Lt/Q8XB9AXDKkEayYiF
	 IZQELYq+5fj6+aEkLBj4ewDFIy+lnZHUGLJ79NqZqjjTIfc4FnMHmYVTMISbonbSfFESd
	 ofCGXOAA06H6bJmT3iuTshkoX7pOlKZCkAY0FN2NN4y8wco0zsV1Zr7L6t/iNzxp1hMLx
	 gc7trfFDGgokUSwoT+HSJEsgQMIvCMfdmearYUwHse531+pzXaR/mNbQtF1udp1QqxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VUl81sCN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035F3606A332;
	Fri,  4 Dec 2026 11:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VUl81sCN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CAA41F000C2;
	Fri,  4 Dec 2026 11:20:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383242;
	bh=3bbbsOcmKYNcZ0L67lOQGSQfaQ+ehTaIoOgAe+9AtCs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VUl81sCNhDEUTph4zqkFSoTAy5FhS5RM1HPOuhYVSLEq4+RycCQMfj1X8q84OwNZW
	 Ze94MAVNOkjq6MENbSu4wuj2Jrm0my0UdqNJKQixpb5MWhOo2WuhHW3YsBU3NboS6T
	 CZuM5r4JRgBmpdRWOo3BpvgzCAkQZ146rkCtiALY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 144/555] firmware: arm_scmi: Update ARM_SCMI_HAVE_TRANSPORT rationale
Date: Fri,  4 Dec 2026 19:03:07 +0900
Message-ID: <20261204100613.388590619@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Geert Uytterhoeven <geert+renesas@glider.be>

[ Upstream commit e637b774416775d09540070ceecf972c59070d90 ]

Not enabling any transports no longer breaks the build.

Fixes: c0397c85b53d0bc6 ("firmware: arm_scmi: Use WARN_ON() to check configured transports")
Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
Link: https://patch.msgid.link/48c4bed8036dcb55f554f513ce2ae61807c5677d.1790684637.git.geert+renesas@glider.be
Signed-off-by: Sudeep Holla <sudeep.holla@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/arm_scmi/transports/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firmware/arm_scmi/transports/Kconfig b/drivers/firmware/arm_scmi/transports/Kconfig
index 57eccf316e26b..66b10f511827c 100644
--- a/drivers/firmware/arm_scmi/transports/Kconfig
+++ b/drivers/firmware/arm_scmi/transports/Kconfig
@@ -5,7 +5,7 @@ config ARM_SCMI_HAVE_TRANSPORT
 	bool
 	help
 	  This declares whether at least one SCMI transport has been configured.
-	  Used to trigger a build bug when trying to build SCMI without any
+	  Used to trigger a runtime warning when enabling SCMI without any
 	  configured transport.
 
 config ARM_SCMI_HAVE_SHMEM
-- 
2.53.0



