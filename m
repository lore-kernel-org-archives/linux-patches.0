Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917715;
	b=5WWwocGAYHZqjriGv2XyMP0J2QqjjNl1T5Ni4pV55bal4isN5gd8vh4fh38moFW8kLyk
	 CmCsC/UwmXiSbS5EGgUF4/BFrcPTuWttP6q0opp6y/UfQpn1dmZOs1NUkXBrs+OBYYOsm
	 K62/XGCa29U6zuc+z8kaoL1FqS2P+xdg645L2zRH1Ih4QVFZqjh9+WH1UNYJCVJ2oxEKA
	 DRgCZjinqnxZnXiRJGZnJ9yu42hOPAgT/Ui41Ak0Cb4yBr5eybtTAeEsC5P0kqNb5g3sf
	 yNDtNpMpbOjkp5LrRhaMsEAuBhbgoDVmLVq/s7xgjka+3Uy8WtkpX8wkekJhoard67Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917715;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oxVZar8PQ45r7ZlraDpJoGe5Q1eOXh0+ZqVtyY0yUXM=;
	b=meRk+hn0JKNCDIr+RaSP/x7QUME8YQAHkNcRDFTxBRVTdNWDFwgEhKk2t8bYp+fCPUUW
	 6kyAkWqoSwNHer+lPYAYE7dKWe001zq3asXwpuO5U/FVMg6fSV10NRm2Q9sQ0JBLhW3xY
	 QhN+Bylep0JU8DkB/Wf7wyws239N58QaohBX/9ubTG5NSrbL7427qF7VPFoJIfhVIsaB1
	 0cLx3ykRhMRsVEA2QEIcXS6CBoDU4WXchbbAT/KTS0SOYgTjGrVhWD+ADuYA+RNHnEtIO
	 ntVTUNuSoDY6J0FUic+IAlsCkzJRnhx3uwk4gCYIRd8SlJIFrSVz6VPn5+hkCb3bh1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jd3hDi9+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D70E6606A31D;
	Thu, 10 Dec 2026 15:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jd3hDi9+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 372D11F0092B;
	Thu, 10 Dec 2026 15:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917715;
	bh=oxVZar8PQ45r7ZlraDpJoGe5Q1eOXh0+ZqVtyY0yUXM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jd3hDi9+z7WJW9kcSZRw7KvTx+U9Pw3tpWq7xsrqT27pFKCB87bkaftOhsyPg432q
	 yU/u+vzIEeJTgnGaTMvCpqRo3HUyjJYXKYddfl7+9tn1Pc/yYVc5Fp0ACccE0LT5Wj
	 OUaqNLkbxT/dvu4k0e9n1nWzWdtP4oxPzmIAtJKM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikhail Malyshev <mike.malyshev@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 329/443] io_uring/io-wq: apply the current cpuset to new workers
Date: Thu, 10 Dec 2026 14:38:52 +0100
Message-ID: <20261210134028.853803411@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Mikhail Malyshev <mike.malyshev@gmail.com>

[ Upstream commit 0659e44ce739ecd856164c75a5325b7959a2921d ]

Since commit 84eacf177faa ("io_uring/io-wq: inherit cpuset of cgroup in
io worker"), io_wq_create() copies the cpuset of the creating task into
wq->cpu_mask, and io_init_new_worker() gives each new worker that copy.
A cpuset change, or a move of the task to another cgroup, updates the
workers that exist but not the copy, so workers started later run on
the CPUs the cgroup had when the io-wq was created, which may since
have been given to other tasks. Workers come and go for the life of the
io-wq, and a worker that cpuset moved is also retired at its next idle
timeout and replaced on the old CPUs.

Keep wq->cpu_mask for the affinity of the io-wq itself, all CPUs or the
mask set with IORING_REGISTER_IOWQ_AFF, and intersect it with the cpuset
of the worker when the worker starts, falling back to the cpuset if the
two do not intersect, as __set_cpus_allowed_ptr() does. Use the same
mask in the idle exit test, and go back to all CPUs when the registered
affinity is removed.

Fixes: 84eacf177faa ("io_uring/io-wq: inherit cpuset of cgroup in io worker")
Cc: stable@vger.kernel.org
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
Link: https://patch.msgid.link/20261111162705.1150983-1-mike.malyshev@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[ sashal: Adapted queue-wide CPU affinity handling to use each NUMA worker pool’s mask, preserving node-local defaults at pool creation and affinity reset. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/io-wq.c | 36 +++++++++++++++++++++++-------------
 1 file changed, 23 insertions(+), 13 deletions(-)

diff --git a/io_uring/io-wq.c b/io_uring/io-wq.c
index 0300bc6d17aeb..d6a8d6f521279 100644
--- a/io_uring/io-wq.c
+++ b/io_uring/io-wq.c
@@ -735,9 +735,18 @@ static int io_wqe_worker(void *data)
 			break;
 		}
 		if (!ret) {
+			cpumask_var_t cpus;
+
 			last_timeout = true;
-			exit_mask = !cpumask_test_cpu(raw_smp_processor_id(),
-							wqe->cpu_mask);
+			exit_mask = false;
+			if (alloc_cpumask_var(&cpus, GFP_KERNEL)) {
+				cpuset_cpus_allowed(current, cpus);
+				if (cpumask_intersects(cpus, wqe->cpu_mask))
+					cpumask_and(cpus, cpus, wqe->cpu_mask);
+				exit_mask = !cpumask_test_cpu(raw_smp_processor_id(),
+							      cpus);
+				free_cpumask_var(cpus);
+			}
 		}
 	}
 
@@ -787,9 +796,18 @@ void io_wq_worker_sleeping(struct task_struct *tsk)
 static void io_init_new_worker(struct io_wqe *wqe, struct io_worker *worker,
 			       struct task_struct *tsk)
 {
+	cpumask_var_t cpus;
+
 	tsk->worker_private = worker;
 	worker->task = tsk;
-	set_cpus_allowed_ptr(tsk, wqe->cpu_mask);
+	/* Without a mask, the worker keeps its creator's CPUs. */
+	if (alloc_cpumask_var(&cpus, GFP_KERNEL)) {
+		cpuset_cpus_allowed(tsk, cpus);
+		if (cpumask_intersects(cpus, wqe->cpu_mask))
+			cpumask_and(cpus, cpus, wqe->cpu_mask);
+		set_cpus_allowed_ptr(tsk, cpus);
+		free_cpumask_var(cpus);
+	}
 
 	raw_spin_lock(&wqe->lock);
 	hlist_nulls_add_head_rcu(&worker->nulls_node, &wqe->free_list);
@@ -1242,7 +1260,6 @@ struct io_wq *io_wq_create(unsigned bounded, struct io_wq_data *data)
 {
 	int ret, node, i;
 	struct io_wq *wq;
-	cpumask_var_t allowed_mask;
 
 	if (WARN_ON_ONCE(!data->put_work || !data->free_work || !data->do_work))
 		return ERR_PTR(-EINVAL);
@@ -1263,9 +1280,6 @@ struct io_wq *io_wq_create(unsigned bounded, struct io_wq_data *data)
 	wq->do_work = data->do_work;
 
 	ret = -ENOMEM;
-	if (!alloc_cpumask_var(&allowed_mask, GFP_KERNEL))
-		goto err;
-	cpuset_cpus_allowed(current, allowed_mask);
 	for_each_node(node) {
 		struct io_wqe *wqe;
 		int alloc_node = node;
@@ -1278,8 +1292,7 @@ struct io_wq *io_wq_create(unsigned bounded, struct io_wq_data *data)
 		wq->wqes[node] = wqe;
 		if (!alloc_cpumask_var(&wqe->cpu_mask, GFP_KERNEL))
 			goto err;
-		if (!cpumask_and(wqe->cpu_mask, cpumask_of_node(node), allowed_mask))
-			cpumask_copy(wqe->cpu_mask, allowed_mask);
+		cpumask_copy(wqe->cpu_mask, cpumask_of_node(node));
 		wqe->node = alloc_node;
 		wqe->acct[IO_WQ_ACCT_BOUND].max_workers = bounded;
 		wqe->acct[IO_WQ_ACCT_UNBOUND].max_workers =
@@ -1303,7 +1316,6 @@ struct io_wq *io_wq_create(unsigned bounded, struct io_wq_data *data)
 	wq->task = get_task_struct(data->task);
 	atomic_set(&wq->worker_refs, 1);
 	init_completion(&wq->worker_done);
-	free_cpumask_var(allowed_mask);
 	return wq;
 err:
 	io_wq_put_hash(data->hash);
@@ -1314,7 +1326,6 @@ struct io_wq *io_wq_create(unsigned bounded, struct io_wq_data *data)
 		free_cpumask_var(wq->wqes[node]->cpu_mask);
 		kfree(wq->wqes[node]);
 	}
-	free_cpumask_var(allowed_mask);
 err_wq:
 	kfree(wq);
 	return ERR_PTR(ret);
@@ -1486,8 +1497,7 @@ int io_wq_cpu_affinity(struct io_uring_task *tctx, cpumask_var_t mask)
 			else
 				ret = -EINVAL;
 		} else {
-			if (!cpumask_and(wqe->cpu_mask, cpumask_of_node(i), allowed_mask))
-				cpumask_copy(wqe->cpu_mask, allowed_mask);
+			cpumask_copy(wqe->cpu_mask, cpumask_of_node(i));
 		}
 	}
 	rcu_read_unlock();
-- 
2.53.0



