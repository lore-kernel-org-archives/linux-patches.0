Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380067;
	b=rRC/apLIBqXtZPYtRrqouoth3MH6JBh6zCaik9m0p7kzSTOzGl1lD8OSJprpkKwynvV3
	 suN277ZFItyj+Pw6sWjoJ88K3GJqALcE43pbqw0HAPHq0XhskBYv/CLTtRW0R5FUHhp6c
	 dXpoqwranOBqj2HCDq0BhoZHWc+O/DKEvuTPhA2Ec6WLQ4kLH2tiOycsv3BbIEBbjjpq1
	 5LJ7PlsvVpy0PZgMNBFGkueiv2ghc0X3CZ1NymiOZDg0/5cq1LN1ytZ9lXlTh37FvhFRs
	 hy1NErj9rurftpzocLE4z0cNZXe2ARnv+n+ISJMshUqoDGiGnry4M+Hx4yhs7Tl3uPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380067;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PLfvLyBHEmaA8n+41b3PJslH5lWyy3YmVcEadpwLzcU=;
	b=PPjln5bZDAhnOKassdSSRjOITGXOT794+e/yClZc1sHAVb4meLv8YlTp/jYJpNlM5tbX
	 RrgVdFYuxW3xKQe2LgJuI2uwKLgIIY4JS6SUQT3Ysis5HlOOY//dPmJZsNXyzhm3a+Apv
	 rubY66FxNqsOG8Y5ufsM3DGZlaes7zQbcWAukNOwllO1ZXE3H2GLdWmCBqnpAZ/iN2UfU
	 oFQZvcHZMOBar9C5aMEoU7xVliA2AnQhFOZmDmhGclN7cqxuSosnlOmN1R51n2lNasaeP
	 csiLgU9HmvOPASAf5dqA9OyGHGXjfIXCjdaLzWCG8W5CjOGxojgUYXAlhrvFskE0X3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pkxr4xTO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A9E606A322;
	Fri,  4 Dec 2026 10:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pkxr4xTO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EB4A1F000CE;
	Fri,  4 Dec 2026 10:27:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380066;
	bh=PLfvLyBHEmaA8n+41b3PJslH5lWyy3YmVcEadpwLzcU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pkxr4xTOG2kXZ0lx6gfNtOF42DZfu0nlT9oHCJGNSTbM5eOaD3E4I1sNN63Yy1+2+
	 /Xc/aR4UbV546xjl04gIozORzWQjWBKWXzuY3SgemAYLCVMW28uXh05WxFSZjsLQUj
	 Ex9KxF3hXCljdgF6Sp/wwVNdkD42hr/X+3mJ+RJE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 112/742] s390/cert_store: Fix keyring refcount handling in get_user_session_keyring()
Date: Fri,  4 Dec 2026 18:59:36 +0900
Message-ID: <20261204100638.109825421@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Heiko Carstens <hca@linux.ibm.com>

[ Upstream commit aa7ee9e9cf17fcc7b0af55424aba6f0abd065fa7 ]

get_user_session_keyring() drops the reference of the looked up keyring
before returning it. Callers therefore use the keyring without holding a
reference.

Return the keyring with the reference and let callers drop the reference.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 5c1140b20012d..789edf58fa2cb 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -308,7 +308,6 @@ static struct key *get_user_session_keyring(void)
 			   PTR_ERR(us_keyring_ref));
 		return ERR_PTR(-ENOKEY);
 	}
-	key_ref_put(us_keyring_ref);
 	return key_ref_to_ptr(us_keyring_ref);
 }
 
@@ -370,6 +369,7 @@ static struct key *find_cs_keyring(void)
 						&key_type_keyring,
 						CERT_STORE_KEYRING_NAME,
 						false);
+		key_put(us_keyring);
 		if (!IS_ERR(cs_keyring_ref))
 			return key_ref_to_ptr(cs_keyring_ref);
 	}
@@ -399,8 +399,10 @@ static void cleanup_cs_keys(void)
 	keyring_clear(cs_keyring);
 	key_invalidate(cs_keyring);
 	us_keyring = get_user_session_keyring();
-	if (!IS_ERR(us_keyring))
+	if (!IS_ERR(us_keyring)) {
 		key_unlink(us_keyring, cs_keyring);
+		key_put(us_keyring);
+	}
 	key_put(cs_keyring);
 }
 
@@ -418,6 +420,7 @@ static struct key *create_cs_keyring(void)
 				   (KEY_POS_ALL & ~KEY_POS_SETATTR) | KEY_USR_VIEW | KEY_USR_READ,
 				   KEY_ALLOC_NOT_IN_QUOTA | KEY_ALLOC_SET_KEEP,
 				   NULL, us_keyring);
+	key_put(us_keyring);
 	if (IS_ERR(cs_keyring)) {
 		pr_dbf_msg("Can't allocate cert_store keyring");
 		return NULL;
-- 
2.53.0



