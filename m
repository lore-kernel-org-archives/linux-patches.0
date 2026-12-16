Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436425;
	b=pVq00YHOYTGsXaGYWsbnruHw8v0Vb8hF2ypgH2bnJMMleaabZ5MwLyIV0ApLax2V177A
	 L9RKr4eOkYJzLn3qD28v+EwnEwl7k47w5EzKMI+PgpTsyk9qeWlcFRdH67S0IQt/tg6C2
	 AISNkmXPnRy6HFWMv9CGESd5yMdyYV9vj68VXxiUuNxIW3uwz6nG+Dkd3vqA50q7nQ4zb
	 xiuKD1keeNaKsZXAHz1I4pjCl2k5aWOWBtfJ8eCO2N7+Gvw24UPFJR5Lpsi8iqECzWn3S
	 n5TzQ9/0KtxE/OX0pqftEBXR322SwduscqJMb85u8qg1cpXCXEVslMLOzXfGjWPpAdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436425;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AkihHbnGce4rJ0Q0gXcFRN72r0ranEneTM/GYVVYm1E=;
	b=SIq5Jmb6LjdGYj+cr14IgMaY4mRW+lCACtnDRk257Xv+AWgz/l4a4msVrjPK4t7IHgux
	 8Ju1dSgkGtaY4PGVpiK+Oo8uGhYgUhQTwfSkQl/emKEb7RnaRXhMvdvRVzB7nWoyi11iu
	 D+NplskAJ7x3veuKmJVMqkNJDpN1tkTvx0Y6YDamlXlc4MCNIzqs7K7+6v5Mpasgg8ccB
	 gyCpvThNbjP7hfX+TMjuksMn19tIOMUfNt0U3AH5RNbpftpRc3E0MSMji2fTI1GBeMPTZ
	 PSHKSPZLrpj23mvmKw1LUR3ff5EIW6gPj9LRjG6XihSiDuyXAGOmZgYBe7ytjZPcKxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C+0g56q+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC21606A336;
	Wed, 16 Dec 2026 15:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C+0g56q+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C45051F00936;
	Wed, 16 Dec 2026 15:53:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436425;
	bh=AkihHbnGce4rJ0Q0gXcFRN72r0ranEneTM/GYVVYm1E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C+0g56q+K/gVwZ3jC0Vcyelu4zwXr29+QTsWNtgv/Uq65iLRxCawo0HJsB5wkBEJX
	 JE1MzdlhwqToXSR7U2RIWlRtfQp3e9GHHaGW9vM7N03lxkskqpijyP7lkh5V6Lrq7H
	 jrCSb+/qeb8F/ozUfbpMcSME1P38Ay5Jen7lZNZc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Stefan Metzmacher <metze@samba.org>
Subject: [PATCH 7.3 1051/1124] smb: smbdirect: use the socket argument in __SMBDIRECT_CHECK_STATUS_WARN()
Date: Wed, 16 Dec 2026 15:53:12 +0100
Message-ID: <20261216145409.106360836@linuxfoundation.org>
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

From: Stefan Metzmacher <metze@samba.org>

commit 27f6326f295b67ad8379654678219a6b2d0b5e34 upstream.

The log calls in __SMBDIRECT_CHECK_STATUS_WARN() used sc instead of the
macro argument __sc, so the macro only compiled for callers whose socket
variable is named sc, and with a different variable named sc in scope
it would log for the wrong socket. All callers so far use sc.

Fixes: 2de35d992ba1 ("smb: smbdirect: add some logging to SMBDIRECT_CHECK_STATUS_{WARN,DISCONNECT}()")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/smbdirect/socket.h |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/fs/smb/smbdirect/socket.h
+++ b/fs/smb/smbdirect/socket.h
@@ -703,7 +703,7 @@ static __always_inline void smbdirect_so
 			__src = &(__sc)->rdma.cm_id->route.addr.src_addr; \
 			__dst = &(__sc)->rdma.cm_id->route.addr.dst_addr; \
 		} \
-		smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_INFO, \
+		smbdirect_log_rdma_event(__sc, SMBDIRECT_LOG_INFO, \
 			"expected[%s] != %s first_error=%1pe local=%pISpsfc remote=%pISpsfc\n", \
 			smbdirect_socket_status_string(__expected_status), \
 			smbdirect_socket_status_string((__sc)->status), \
@@ -717,7 +717,7 @@ static __always_inline void smbdirect_so
 			__src = &(__sc)->rdma.cm_id->route.addr.src_addr; \
 			__dst = &(__sc)->rdma.cm_id->route.addr.dst_addr; \
 		} \
-		smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_ERR, \
+		smbdirect_log_rdma_event(__sc, SMBDIRECT_LOG_ERR, \
 			"expected[%s] != %s first_error=%1pe local=%pISpsfc remote=%pISpsfc\n", \
 			smbdirect_socket_status_string(__expected_status), \
 			smbdirect_socket_status_string((__sc)->status), \


