Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389570;
	b=P400VyjniFvqvKZyuXlbxcu+4Yhrk/yU0xJw8ee8bEhNo6EsP+3yTLCnkThKXuZgY5Am
	 cnuuYPTA9pBmTnnhp+UoZJXfRB6+fmmPyj8AYu9YiXl9/avV8Yki4JEfWfU+lZSdHnbeY
	 Owj7IHFIqW1L7wSSKR/VNHNmH2OkUZRe6gwjI8A51a6M+kdEbwClUhTcPbUhiZfIBhecW
	 nYSEW+qOsBkbR7LfmhjBx3pGA6zQqedHr4QGfSSU9pf5uwgF/Lx/Aqd5UXUhmnaKAmOJ6
	 lRVAhmGJTtyMUpVVjOgRtwr+2eNKyju8EPf6G4Y8jPl92FIFiB9K/DPz7h8J34784vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389570;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bY7hm6DU0qtt1045Zs5nxNqJ1WzZpgo1Nu4RSpR7m+U=;
	b=smVNdOIbyqtZm/j3izytvzPPkietk+I0y6hYsCuRwFStJyNj1zVNKHRiEKkS7DdZx7ZE
	 wrX8dmoahVFkrEqYAMROg5u3hPhL5M6Pztf64MgvpzyKJNLcqV1SH9OZu0zmUL8qf8zLL
	 YZhqoSyt7nz/H/xz2SyhdSvKJFXJOQsT3hgjHRz44+KzZ1Jq2W8CJ4vH/qPMLqYg+T+Gn
	 Xk3OgTA/Z8VTSw0tMtimFEpfn82b/gY73qLL5zMfeI1sSg02itL0h/h3fQycoG0YQDLK0
	 4Y7sMXBGL5eWi77q0EZEiVtenUILh2MjgPNKgCjqJkioox1bhfu261pg3QkmRpnzLUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="MWf/zZJH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC0F606A322;
	Fri,  4 Dec 2026 13:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MWf/zZJH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C1E11F000C2;
	Fri,  4 Dec 2026 13:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389570;
	bh=bY7hm6DU0qtt1045Zs5nxNqJ1WzZpgo1Nu4RSpR7m+U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MWf/zZJHkUmmjq9KvhmUcevmtSPOtYJtRAfKaaKUTECYJSBxxgwusLtQ2crUfHxmL
	 v2dKMxmOihlAUDq7d42CovWbNOF4BSRPq66eMA2md48yXuJ6OiXDiO+wZS2cyYZvgU
	 DI3o1jiGGpUwP5nrdTO7PqR4Me7RyuBj/vOHErZE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.1 1043/1059] KEYS: trusted: Update static calls before init
Date: Fri,  4 Dec 2026 19:09:34 +0900
Message-ID: <20261204100710.975917210@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Jarkko Sakkinen <jarkko@kernel.org>

commit f8b462c497549e9991299156ed0e019eae8524f1 upstream.

Given that the static calls are updated only after ->init() returns, an
added trusted key can race with the callback initializations. This can
ultimately lead into null dereference as static_call() is used unchecked.

Address the bug by updating the static calls before invoking ->init(), and
roll back on failure.

Cc: stable@vger.kernel.org # v5.15+
Fixes: 31de287345f4 ("KEYS: trusted: Rollback init_trusted() consistently")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/keys/trusted-keys/trusted_core.c |   15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

--- a/security/keys/trusted-keys/trusted_core.c
+++ b/security/keys/trusted-keys/trusted_core.c
@@ -358,14 +358,19 @@ static int __init init_trusted(void)
 		if (!get_random)
 			get_random = kernel_get_random;
 
+		static_call_update(trusted_key_seal, trusted_key_sources[i].ops->seal);
+		static_call_update(trusted_key_unseal, trusted_key_sources[i].ops->unseal);
+		static_call_update(trusted_key_get_random, get_random);
+		migratable = trusted_key_sources[i].ops->migratable;
+
 		ret = trusted_key_sources[i].ops->init();
 		if (!ret) {
-			static_call_update(trusted_key_seal, trusted_key_sources[i].ops->seal);
-			static_call_update(trusted_key_unseal, trusted_key_sources[i].ops->unseal);
-			static_call_update(trusted_key_get_random, get_random);
-
 			trusted_key_exit = trusted_key_sources[i].ops->exit;
-			migratable = trusted_key_sources[i].ops->migratable;
+		} else {
+			static_call_update(trusted_key_seal, NULL);
+			static_call_update(trusted_key_unseal, NULL);
+			static_call_update(trusted_key_get_random, NULL);
+			migratable = 0;
 		}
 
 		if (!ret || ret != -ENODEV)


