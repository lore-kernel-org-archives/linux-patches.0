Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910293;
	b=QrGe7guYyhUew+RVCh+UMNaxZ3wuBImJ3UNCuUajkqtdDCJVqyEogH7ciqZZmbQXFCtB
	 beb5GQbdlgPPkU7FY2tVweJfwqliKKhyVbBkUTJwhi9R5fHxMVnxKeoJgo3k8NrHxhkkP
	 vhqdJf0B6PiL1JHPIgFTckKtxZc2xW5DQr5KTk2/mC+inSOU7mfFSzYHV7nAtTCiM9kRx
	 W/LxsPG5WssedHlg81piQVzhNtx3JOWCBt0LzaVOlpLtjHt8ME7nw2/Jh8CiRuIAuo8e0
	 eWgjK5qKrxTYmlL0LnbxsBfSQIHJDURDFX7XmRtijzK3TQ5x1H5E+SxW8MGTWVS3aog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910293;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=shDJBL+RcOAjyCH0bxUY7NVbrvjYNM2hhb77TqDOa2s=;
	b=fottQQ7Qgx+PngUWjxlXDqKnoMaUOu4CHb9tvDe3dQ+5vgzZpxPSjpLUWTQmV/hm//gv
	 4Imf9RPS1HdHXLfwryuBAYXEzkppHNzFEi+JLfQ5/kkZHsuQQIjXP2iWbd9ZJSGAjIvqG
	 A+PSdDDwq9dBZm8hkk26Rtl7xNKYp5tLXfkamIMmB3dQmSkRcTbhXYScaswlQP20jt3ZG
	 EJxmYyOVuadxepW490vRzOYlX/AkpSyQc/VOuo2fdmUdH2dKx/vSI15wRVglfYqhdBe8P
	 rAeA1+WtU7iDJw9YtODuA9jz7DxCmSxXt5GAvnzKh434a/rCmG4PSiSUHUuS1krNA7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tzZycyDM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 976ED606A31A;
	Thu, 10 Dec 2026 13:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tzZycyDM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E56A81F0092B;
	Thu, 10 Dec 2026 13:44:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910293;
	bh=shDJBL+RcOAjyCH0bxUY7NVbrvjYNM2hhb77TqDOa2s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tzZycyDMUIxEXLGduHjsoszemB0rx1DNtguXvQbIBub5rjXYZFq5bDVllIwyyX9ER
	 Uuh4FI1iq/7cUs0op3I79FQ8m0qC0n2pQcuqbBGqw3onfd49Yve60+FZJwaSLFX1M8
	 +Uw/YFRBnnMNcsGaWbTVF9UdMMxOJWbUb5K9cD2Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sechang Lim <rhkrqnwk98@gmail.com>,
	Pavel Begunkov <asml.silence@gmail.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 7.3 034/509] io_uring/bpf-ops: validate loop_step before registration
Date: Thu, 10 Dec 2026 14:33:01 +0100
Message-ID: <20261210134024.178350769@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Sechang Lim <rhkrqnwk98@gmail.com>

Commit ba0084f1402bdf2946282290a3fb0af8f3544759 upstream.

A struct_ops map with only ring_fd set leaves loop_step NULL. The
struct_ops update path skips a zero program fd, and bpf_ring_ops does
not validate the completed value. Without BPF_F_LINK, the update then
calls bpf_io_reg(), where io_install_bpf() triggers a kernel warning
before returning -EINVAL. With BPF_F_LINK, the warning occurs when the
link is created.

Validate loop_step before either registration path. Reject an incomplete
value with -EINVAL so malformed userspace input cannot trigger the
warning.

Fixes: 98f37634b12b ("io_uring/bpf-ops: implement bpf ops registration")
Signed-off-by: Sechang Lim <rhkrqnwk98@gmail.com>
Reviewed-by: Pavel Begunkov <asml.silence@gmail.com>
Link: https://patch.msgid.link/20261119115942.3613868-1-rhkrqnwk98@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 io_uring/bpf-ops.c |    8 ++++++++
 1 file changed, 8 insertions(+)

--- a/io_uring/bpf-ops.c
+++ b/io_uring/bpf-ops.c
@@ -157,6 +157,13 @@ static int bpf_io_check_member(const str
 	return 0;
 }
 
+static int bpf_io_validate(void *kdata)
+{
+	const struct io_uring_bpf_ops *ops = kdata;
+
+	return ops->loop_step ? 0 : -EINVAL;
+}
+
 static int bpf_io_init_member(const struct btf_type *t,
 			       const struct btf_member *member,
 			       void *kdata, const void *udata)
@@ -269,6 +276,7 @@ static struct bpf_struct_ops bpf_ring_op
 	.check_member = bpf_io_check_member,
 	.init_member = bpf_io_init_member,
 	.init = bpf_io_init,
+	.validate = bpf_io_validate,
 	.cfi_stubs = &io_bpf_ops_stubs,
 	.name = "io_uring_bpf_ops",
 	.owner = THIS_MODULE,


