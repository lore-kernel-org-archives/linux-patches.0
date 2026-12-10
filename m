Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914881;
	b=nokFzWpveFM1amcbcrbn0sGf2sNSVJAme+EYFpnYkNY6uFw6/gRX4w1eZAC7ldd1XKQR
	 lGGklIQlCVqjo+HpDw4rGL26SmA56TpaQMNHzrZoMxXveErLNJ/USIWJS3W0Uw96X7uvf
	 de4/sHV1WmO//deTz4uNuQfUXFjA+V7AQ7RgEv4PyV/qEhDOut7mAxWPEKThkoot5rK+d
	 wxBSu0E9hPVXxniPg5wW1+7A6gVdYEDAKxrkxgGlMGmdHhuA2rpUcWWo5p50JH+CQVgJx
	 ACLiJ6xdZawma36uOKseP5nziwBjn+cItNG5Y77gg1ekW29ybYN/XWQEoHgZcAAJ78Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914881;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9ZLJ8dt8c9dum7vtXEQ3kI6uVlD+Tu+Poovu/Kj9izI=;
	b=wOodcCVnrPqL4ffFqO7I2h0e/Z99Uij7rnW8IqG05WnCXoeqed92iFut5k5xSzZ9H3ki
	 ZY1eUUhpV5iKk3GlLlhlS6mtQsBJCsT7igYfnKF7YnQxSM+ysuF1DDmgD7cO/3yKTqN6n
	 45lRDdiTwEAO0lk7MesCw1u8cTWB9Tn3Vj8SSrt1jYbiBhWIVi+OaRXCrRt3eDMDCHu/o
	 qdz3cvsqB6IPiHQDF388KqUZz1ms8EnKSyUib5Sczcexp4WgYeL0mXu3La2550PtsQ9/e
	 idKAQYyMXjNzZO1JNngiGj17z2oqArr5E9aLcped6SKmAeWncWIDrC1DlTEIuEtdQVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c3HvzYy5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A57606A690;
	Thu, 10 Dec 2026 15:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c3HvzYy5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1EBA1F00A06;
	Thu, 10 Dec 2026 15:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914881;
	bh=9ZLJ8dt8c9dum7vtXEQ3kI6uVlD+Tu+Poovu/Kj9izI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c3HvzYy5hbs5n1qVkYSoz8WyYkFg8R+KEzMvOW15phvbFrKni8pYkuAKkSz9vTwEQ
	 0o3vAqKLWlavznSGYrKpiqQ9dmTSZ/yjOG2C0d8QP0RdTNVSSLs+SW/bpNEQj7NDgI
	 nPnKdegbvga1J5fUbIZw45E6L1OFRdamn8aNDVOE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 424/592] s390/cert_store: Fix potential use-after-free in invalidate_keyring_keys()
Date: Thu, 10 Dec 2026 14:38:15 +0100
Message-ID: <20261210134043.019622267@linuxfoundation.org>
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

From: Heiko Carstens <hca@linux.ibm.com>

[ Upstream commit 69e0c49331475082e0b92cbf320e3e5a1deb889e ]

Drop the refcount of current_key behind all users of current_key which
dereference it, like e.g. error logging.

Fixes a potential use-after-free bug.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 31feebc10b400..27a3cec32d4f9 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -366,12 +366,12 @@ static int invalidate_keyring_keys(struct key *keyring)
 		pr_dbf_msg("Invalidating key %08x", current_key->serial);
 
 		key_invalidate(current_key);
-		key_put(current_key);
 		rc = key_unlink(keyring, current_key);
-		if (rc) {
+		if (rc)
 			pr_dbf_msg("Couldn't unlink key %08x: %ld", current_key->serial, rc);
+		key_put(current_key);
+		if (rc)
 			break;
-		}
 	}
 out:
 	kfree(key_array);
-- 
2.53.0



