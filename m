Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433038;
	b=ZxxM364ecMwPRVi7TfCGTojl1mhUp9fc3nKVSe2CRqKYdSqGs74JuvvoHfMC8r0jeCdV
	 3juySYLyvynOZ4mpcrDdND7BPvFIKQmX/bp0mNYfjIxfRTwO52NtZcsyqWcpCeQiAcYa/
	 gA4GC8VArP5t5BqUoQX3vb2R49Dkl4Y1HxFaVG7Ovn6Q6NB/G//cBIi4129knwaOr1Kf0
	 iXc+cuOKo1OwTX6ddbXxx9SesGaaT/H5XIbAjfTtNPhe+iL2wKA3EpUkr8j1NgoP9PpVD
	 gQR/jwmRn5moTrBp6Y5nBcstxHGRTNHPgucHSOVZbusGS7kpDHLHvKITl9trhgpFK9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433038;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=saNP2y+gos3eKR53kQc9XpCsGqmedQnvWfXON7oDxs0=;
	b=IDkWeQ0dllGyXJykWOwkYwU822YUNCOkvYorMqdQiBbEJHlX28SvdtOzXRVnHuWfUV9A
	 OG94/K0v+slTvR9LIYCaJ4Gzw7eP+djNtPpAVQ5qnTxEFbV4h9akqMsxmjbxGjEhto9j+
	 PkXh0REyXNts6e2CYwBkWecyjPQ0VAG50aoKPljkGGdhG81GhKXIuci2mNxroPQqRKCr/
	 /2C1EfY/zsh85pVG45Metizz0AmikFG5GgengHIXKit+5WNNtatMX1JzXWBj6aAGol/70
	 LhEhSbR7D69Nx3eBVJhggjCm59Hx5pdATFLSYS5zuatp8qwrBsI9em0At0eyyeeolag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dU+UANT6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372CB606A331;
	Wed, 16 Dec 2026 14:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dU+UANT6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 874051F01562;
	Wed, 16 Dec 2026 14:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433038;
	bh=saNP2y+gos3eKR53kQc9XpCsGqmedQnvWfXON7oDxs0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dU+UANT6PXBPTYYdL1/ZHBe8/HpZwYD4U38RTLa4S4MaKFLeiKcDQfK5H4dGFEiHX
	 +d7aMQ/ClLQRnwfeB1lDmlpJUrU4sAQ4AZni4wXvh38f9Q26LRydLt3FO2allaXZlc
	 9le64Xr6GavHntSXWP1wtWZ5cuOusiTupmrNveNE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bart Van Assche <bvanassche@acm.org>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0061/1124] locking/rwlock: Pass rwlock to __acquire*() and __release*()
Date: Wed, 16 Dec 2026 15:36:42 +0100
Message-ID: <20261216145344.191730577@linuxfoundation.org>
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

From: Bart Van Assche <bvanassche@acm.org>

[ Upstream commit 77baf13e36316535beeb299ab7706ef2dd479eaa ]

The !CONFIG_DEBUG_SPINLOCK definitions of do_raw_read_lock(),
do_raw_read_unlock(), do_raw_write_lock(), and do_raw_write_unlock() in
include/linux/rwlock.h pass the hardcoded identifier lock instead of the
macro parameter rwlock to __acquire*() and __release*(). This compiles
only by coincidence when callers name their local rwlock_t pointer lock.
Pass the macro parameter rwlock instead.

Fixes: b97c4bc16734 ("locking: Make sparse work with inline spinlocks and rwlocks")
Fixes: f16a802d402d ("locking/rwlock, spinlock: Support Clang's context analysis")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/bab365b09cb3f7da69aae4e92f20e4129c647533.1796421357.git.bvanassche@acm.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/rwlock.h | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/linux/rwlock.h b/include/linux/rwlock.h
index 4e67cd934d8fd..396eb022bbd19 100644
--- a/include/linux/rwlock.h
+++ b/include/linux/rwlock.h
@@ -36,22 +36,22 @@ do {								\
 extern int do_raw_write_trylock(rwlock_t *lock) __cond_acquires(true, lock);
  extern void do_raw_write_unlock(rwlock_t *lock) __releases(lock);
 #else
-# define do_raw_read_lock(rwlock)	do {__acquire_shared(lock); arch_read_lock(&(rwlock)->raw_lock); } while (0)
+# define do_raw_read_lock(rwlock)	do {__acquire_shared(rwlock); arch_read_lock(&(rwlock)->raw_lock); } while (0)
 static inline int do_raw_read_trylock(rwlock_t *rwlock)
 	__cond_acquires_shared(true, rwlock)
 	__no_context_analysis
 {
 	return arch_read_trylock(&(rwlock)->raw_lock);
 }
-# define do_raw_read_unlock(rwlock)	do {arch_read_unlock(&(rwlock)->raw_lock); __release_shared(lock); } while (0)
-# define do_raw_write_lock(rwlock)	do {__acquire(lock); arch_write_lock(&(rwlock)->raw_lock); } while (0)
+# define do_raw_read_unlock(rwlock)	do {arch_read_unlock(&(rwlock)->raw_lock); __release_shared(rwlock); } while (0)
+# define do_raw_write_lock(rwlock)	do {__acquire(rwlock); arch_write_lock(&(rwlock)->raw_lock); } while (0)
 static inline int do_raw_write_trylock(rwlock_t *rwlock)
 	__cond_acquires(true, rwlock)
 	__no_context_analysis
 {
 	return arch_write_trylock(&(rwlock)->raw_lock);
 }
-# define do_raw_write_unlock(rwlock)	do {arch_write_unlock(&(rwlock)->raw_lock); __release(lock); } while (0)
+# define do_raw_write_unlock(rwlock)	do {arch_write_unlock(&(rwlock)->raw_lock); __release(rwlock); } while (0)
 #endif
 
 /*
-- 
2.53.0



