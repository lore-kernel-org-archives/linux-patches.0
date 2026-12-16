Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440031;
	b=eULPPruQawj5pxgsxg2Y7cBKBWjw9Umo+Gyct392t4nuYOkJnSzviO6yj9R6zMZOJRlj
	 MqRakwdxxTmh42gG1D5400kx0nDchuVAmjprZK3Gndv9nFv8IM9PPBeKHh42BKslEoRCE
	 Sgej1jZULQYqPM+POIsgQerua35qVqWlus2hF+kA5sA6m3sFtMfmRNtDIRfN81oZ+nFCe
	 ojVKrEPE5StZfUMqn0GTJmf2nWr1/t0hwFbn6mg+dI8mDJK5wL97VqFXAWjdx6OID5URz
	 oU0aVlasfNwms5EIUAj+ghTQcIzWJQeN5DLc+WtpiSJspHKoS/oSOWnrhYwg8MjvKSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440031;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=got0gZVynpQhyOeunduLzPNKp+SYrZbpxqow8DzHCiM=;
	b=hQ1GxVMlHa0CvpOFeXjqbJaUoJUDIOmbsv2VyYglf/CQHLRZdSzHbVTjx9GzE0nYBUv1
	 efkz7mZba7SHZpGrZ3ZsVvKdz7hkgiWd1tJjjRYu/+WWWf9pX1/99nfjUVKakuAm7gG7E
	 T3A6wnWxIYjWD0XgVvudQ2ZEuMBznpy8CsTpmWzFAqOh/hqTlFXwvs1SQIUIQyThY/o1W
	 1gP2aJAnHuyvWvnFexA5WFB/tnV0lJPKwRsmB+Dz+gUwnWBxJ5ikKEh7n9fTQHXQjUxNk
	 gpKyC/uZw4C8lWJyA6m7tKQzrB2nTHuqqglVa5p05eHpH6y/N4QSADIKE+UK7dkBdGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m2+JreS4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC41606A31D;
	Wed, 16 Dec 2026 16:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m2+JreS4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD3DC1F00936;
	Wed, 16 Dec 2026 16:53:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440031;
	bh=got0gZVynpQhyOeunduLzPNKp+SYrZbpxqow8DzHCiM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m2+JreS435tN+4256auPHdTEqKNRgSuO/jqg6DocDLX16B1+DYusMfPdN1APBYYek
	 6Opfxex2v+GZ1R8PSGfrEoCEQxqqcqcNC1C5USFOjImll5IjPYKrgPkTsNAg1aVTSY
	 +2PZADAchMygfVR6gSA8becZVQz/210Zua8lDZ94=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	lvc-project@linuxtesting.org,
	Georgiy Osokin <g.osokin@auroraos.dev>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Jens Wiklander <jens.wiklander@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 908/986] tee: shm: dont warn on an oversized page array in register_shm_helper()
Date: Wed, 16 Dec 2026 15:52:47 +0100
Message-ID: <20261216145350.734439161@linuxfoundation.org>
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

From: Georgiy Osokin <g.osokin@auroraos.dev>

[ Upstream commit e4284bb8eb05d78cd1d79f618bd4c931d9ad33d5 ]

register_shm_helper() sizes shm->pages from the length passed to
TEE_IOC_SHM_REGISTER and allocates it with kzalloc_objs(). A length above
2 GiB makes the array larger than the page allocator can serve in one
block (MAX_PAGE_ORDER), so it trips its order warning; on a panic_on_warn
kernel that is a panic.

The size comes from userspace and the request fails with -ENOMEM anyway,
so pass __GFP_NOWARN. kvzalloc_objs() would not help since kvmalloc
warns above INT_MAX as well.

Fixes: 033ddf12bcf5 ("tee: add register user memory")
Cc: stable@vger.kernel.org
Cc: lvc-project@linuxtesting.org
Signed-off-by: Georgiy Osokin <g.osokin@auroraos.dev>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Signed-off-by: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
[ sashal: Replaced kcalloc() with kzalloc_objs() in register_shm_helper() to match upstream. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/tee/tee_shm.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/tee/tee_shm.c
+++ b/drivers/tee/tee_shm.c
@@ -445,7 +445,8 @@ register_shm_helper(struct tee_context *
 		goto err_free_shm;
 	}
 
-	shm->pages = kcalloc(num_pages, sizeof(*shm->pages), GFP_KERNEL);
+	shm->pages = kzalloc_objs(*shm->pages, num_pages,
+				  GFP_KERNEL | __GFP_NOWARN);
 	if (!shm->pages) {
 		ret = ERR_PTR(-ENOMEM);
 		goto err_free_shm;


