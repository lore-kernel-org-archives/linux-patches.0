Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913277;
	b=FHS6+gdEokLPJ1qJ8bWe0AWrlg2m6EJB3Y6RMz6vDziqa5wpfkrIWsGyzLh32IUOdHZf
	 nbiLYU2Nf7wUzSBXgTewhFDgxiS5Uajdf8+VozHEa3N+ZJSfirEybxD86dP3XfQ1pC8au
	 zOQSVATgM+yTYYE/ivtamYXGlsSUGgSA8hVqdjatIr2GcJpCP4ja8h50gdbdAwysljg55
	 1aFG2Kx/lMPK++14jOXsyBIEOnrXNWIVLJpF6LxLu86NQ1+Kf/tDh6agGAkLEbn3iwndx
	 NNhkFCsMywUklycXUUwvZq8QND0DkROTPJfNnaj7XSPEpy9HxIREimr2nuLylELfOHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913277;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bvE0lKPr5iv4H3lQl301L7tCNR+AxiGi0cvzP/jtoTM=;
	b=N5SuEdb6XTq/OvCXaYsYy0N8vOkoZOx5E71r6KTr/Xy+rihXE7AWEBShEs+3Poo4BHjq
	 XOh2KJm/Fvk14EpI6ULaq92PbisLRnIp7eBwtEIPkbx6FHUneVtNaaAk+XeuCyRneC3Gp
	 BEhDTjIGlZb5La0iFTOq7yHqWjepuAyZz9GIio1xLanywUJZAHEyJ+DUMK6zcAlA3Ui5s
	 YqLX6lsVMSdajd57OrAtfuZ3qhM3sIcc5Jd9qfTF5Ye4dEO4d3+AgvxUZdIPRQgi5c/AZ
	 6eE0gxYQkjKRca6i8wvw1TEmqcZaTw1STY3CW9KgPXaG5qNOiFsd64wvEXmNnlVywQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0RYGwQMn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CF3606A33E;
	Thu, 10 Dec 2026 14:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0RYGwQMn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C2141F0092B;
	Thu, 10 Dec 2026 14:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913277;
	bh=bvE0lKPr5iv4H3lQl301L7tCNR+AxiGi0cvzP/jtoTM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0RYGwQMnSlVYerXCVvOBdLFP0+j+34laJjE/xRUZb2u7A458UHrZBOApIQ80EgFdR
	 TSVHWqZEMlDVYy5iyS6IkUaMMOb0ZzbaaMcUHzsY/86zEx0ogbCxAOyKuw+QMmzWXD
	 NLmlsK3CsqPBukTTLbpkLO6b4lGZ3XdiDlyVQ3Y0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 390/588] s390/cert_store: Fix potential use-after-free in invalidate_keyring_keys()
Date: Thu, 10 Dec 2026 14:37:42 +0100
Message-ID: <20261210134041.917111449@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index c18cc1b289630..d10504f58e1c5 100644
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



