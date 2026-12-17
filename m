Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797496377;
	b=jC2ukkxbvxe9VOvziqH4nBsPDsG/UnjmovW34ihzPJlOIXxqGYBLpTOKstiS0Y77aDFi
	 ZQWSS+/7+m43HzeJYSZ+i1iX8iXGpaYQtrDt3iubu6+zztITDJ6YhPbAEZWz3AGzcaU2q
	 UidoJvu60+/j8eurJpChX/BZ3Qi1SINjtVovvKSTrX1BhJKL57erEymB2abtPc1swV26a
	 VQLhsXQAKGdsHNX7J/OBaSRefUO4zJDZjC9LTpEMg/xRWQ041SvoH+QQB0pLzQFKaRhZa
	 ZlsMyJ5FgM2nFds7Dk71KITlVM6NcX8GOzL4Xhp38YfM1lb9r1q00VIRNayAdNW4ufg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496377;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis;
	bh=tWaGhZTSkiuJwVHDWopfgRn66iuXxEPoHRFEpEStzIA=;
	b=BAUxPoQ+ESplFou6mHlAZMY3PtyqK0M/9v3AtrAaHnusb4/ORuv3kMOJESSK84vjPUv1
	 waQzFb2b3BhHf5Iwbx2gFdonxXW7Zi+Cn6AY4HkIB++HFCGI+wriRtIPUPWuwG7MY1bSv
	 BTq/lItiaEqVZcMimowpod5da1Ta5mDovaVVl09gHA0cFlKTwaEmkT26G5Qk1T6m6ugCE
	 FlMnh+kfiQfnW6MjuQhA6qpObFiAINoEAYJB22hg4LusEt0n7dl/3AgTBisQYxx39nZvZ
	 swe1mrNIJsz7gAAv/UG2bWgk51VZJtNRggV6HxtH7GbFWfghStEXWFmWfDb6nXq3q7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=wFNFlbsz;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Svv4SnOE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB56606A329;
	Thu, 17 Dec 2026 08:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABB56606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=wFNFlbsz;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Svv4SnOE
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH07k8B3425284;
	Thu, 17 Dec 2026 08:32:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=tWaGhZTSkiuJwVHDWopfgRn66iuXxEPoHRFEpEStzIA=; b=
	wFNFlbszL3pHqV89aN63xerLYyXWLoCgcYrL1r/QdAHFVFHo6qfWRunxRWYHY/i+
	wSMzgU+KljxNOLaiyP2gf8QJ6SDfW5Hm+UoUxPYJwKZ8ZvfQuy3W4eJS3hd+6xk/
	ugNsg1woDNJReXxwTBX+seqb3FWi5eAooZ6a7GjDyjQcyCi4hIn7Pv9nTdPQs7Oh
	TynO6rIMvRr2oCvXFzXoTZKJ0Md2uiugSJCtqewW7fG7RG2b7uClrJcYwU3Suh4q
	YHK3UwfxBSrax9EE8Qc3Lf+mIqfppD0HpwxmTncOBNeWRimntQGI1NHoAniayBLf
	N9xiemMJXDqUsJOu7GsQYQ==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyeufqt5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 08:32:15 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7dR243229124;
	Thu, 17 Dec 2026 08:32:14 GMT
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012023.outbound.protection.outlook.com [40.107.200.23])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jmam6u57w-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 08:32:14 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dHEmCL4MdcdS45zeRn60wsw93zBzMRfCotqhw1TV+YmN61EF34nNaYlF2yL6fEXqde9RMujrM/IAQIZLprC4eIjYib8dQFwH5DsuoTmbza1ylw2Jx/AKEAQYgEbGUqXAnPw2g1sApOH6yJONGrdUckdar9D+LTSQYRxzcLzC7oof3eijKKnnMqe+jGylXaNMxCt4vdjt/SGwUMTKl+0s2Ir6lxpMO1adkXnJsc3rRpj8FKwzDNX3IJYMkY67E73vDzccC83udgCSaqmCDgVSRkwwXjBj7mnNtHhws+XGpiEx3MEN/sZbqWsWbYIdngy3FKLMEbbk46/bE4nstT+Plg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tWaGhZTSkiuJwVHDWopfgRn66iuXxEPoHRFEpEStzIA=;
 b=Zp0EeEBaqKzcXshlHhlllnLK0GQk1s9mVQWcvgN1P2zBDg49G4tRjOd1Je03WUNJVT8caASg4dMcK6Pc5nSqCQrHpg2v2oackK6pa9Wa++eqbLDEJavB+l+KHQw4VAvXI2wFaxf0xf5wchnhDaDRl3DV3DHQh/yetYAYpjcvamCvqeYiYKTx8bNMpnXxVjiOsfN0b/HPiAnXvz7QytJZY4Din79bsHwn+h7knROqFm+ly4WC0x5b5NxfkZgSq2RDHxEnLSJtekzizoV5ukbEZHd+JVdajU2/vywf8Qlf4f/BLxwudVnra9och/7u9r2DBHGum0WYt4GeX0oI+UpaMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tWaGhZTSkiuJwVHDWopfgRn66iuXxEPoHRFEpEStzIA=;
 b=Svv4SnOE0B/Z5PbzU1MIeewkrLI3cMkrk7CW/wg1Tbl2zfMtzqbN9pO6+rWwUacEw+wIdSwThRZj+M1XFPBgSykgmCQvQ57zqJp6gXM940QjAvNAzCsqIqmcqK7X0Z7jbdFzmSROanpnkGDMdsBLA1hyWnQSrEZP/GJwpkQUSms=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by CH3PR10MB7305.namprd10.prod.outlook.com (2603:10b6:610:12e::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 08:32:11 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 08:32:11 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: bpf@vger.kernel.org, linux-arch@vger.kernel.org,
        linux-debuggers@vger.kernel.org, linux-kbuild@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-modules@vger.kernel.org
Cc: Aaron Tomlin <atomlin@atomlin.com>, Alan Maguire <almagui@kernel.org>,
        Alexei Starovoitov <ast@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Andrii Nakryiko <andrii@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Daniel Gomez <da.gomez@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Luis Chamberlain <mcgrof@kernel.org>,
        Martin KaFai Lau <martin.lau@linux.dev>,
        Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
        Omar Sandoval <osandov@osandov.com>, Petr Pavlu <petr.pavlu@suse.com>,
        Sami Tolvanen <samitolvanen@google.com>, Shuah Khan <shuah@kernel.org>,
        Song Liu <song@kernel.org>,
        Stephen Brennan <stephen.s.brennan@oracle.com>,
        Yonghong Song <yonghong.song@linux.dev>
Subject: [PATCH bpf-next v2 2/3] resolve_btfids: drop non-percpu DATASEC
Date: Thu, 17 Dec 2026 00:31:58 -0800
Message-ID: <20261217083203.680771-3-stephen.s.brennan@oracle.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261217083203.680771-1-stephen.s.brennan@oracle.com>
References: <20261217083203.680771-1-stephen.s.brennan@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BL1PR13CA0221.namprd13.prod.outlook.com
 (2603:10b6:208:2bf::16) To SN6PR10MB2557.namprd10.prod.outlook.com
 (2603:10b6:805:3f::22)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|CH3PR10MB7305:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ef3c18a-4688-432d-cafb-08df5c183e59
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|56012099006|261009223027099003|6133799003|3023799007|22082099003|18002099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	22zCHoXbP96SmDmeCRZAJ+dDsRW+rZTU+ZOBfUy58SYHgY2G4bxHsXZdvGLu5NS7LWLweqXB9sBoiN8wMjg9ygFm5P+qNBu17msFfgvqMVQONruVrSjBdDgO/XAhT3pg97gHbpcjcyC2X9qg6ujfxXd4aAjQi4/RwwyloL0mEu6zpGRBOLGYr58H64afUKlR4pUHOtLoqUTdRiCI8XbXZ19waVysOwI6yHqZe3seydS4nQVfsWCuM2dbhzCblU9YvcMD0yeILQCfB5g+9W6T/um5r2HTRDQ+rVWuN/8VUGJGm3rzSDih0YRVjecEBBe0e4DIPhcuqlNdUJf+u2+FX5rsfiN7w7ms8kzw+G+TKGKpQXiWdtrQ9DDMoZkXL1m6df4kaIDtEx755TI4pQlolOImLjeG4HTGKBJQ1soq6AbAiepZ2HqbWqWxJ4VLp3GuMQxhARSVrORUHWIHrs0u2o+2yJfvpM862EkCs48asoMmhD9vR45v72RYT22rYtZzS20JhPEiJRhab/6XKHrpss0U3YYRA6nIROtAi+aa/4OvGy/zM15UmA4Tkp6AN1N6gBVYpcaaZ9cUuZPtMLLitn9a1R7cmotO8S9dMQlfvLFhTO4AUymDtB92X2UMwreDAwTBCO77CWeSJLvtLvRqG0V0Mj73BtFEnT8X/wFZVb8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(56012099006)(261009223027099003)(6133799003)(3023799007)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?V9JOoR3iuq4XMjLN3MpkjYu5lmeYGbCirOdJ6ky8aY3tpzgp5Xsj01MikY1S?=
 =?us-ascii?Q?5T4YtzsE8E9Tvva9IWppYH0DrseDFpGV8QOEUZzej4n+nD3q+JaOQP6QlCCC?=
 =?us-ascii?Q?OKcILwnQP4ciEhIEpIpnlI7m39hvRNrB93CtZ7tQNNHOq3+40rRpsdmWIodi?=
 =?us-ascii?Q?hFh9Uvfb+DIVXvnkfEzMmDP2AOaC/2cL3bNiLH4wtkC9gyKm94mXOY7eE1g0?=
 =?us-ascii?Q?XdIyiVDeE/Ev5+e4r+EsbvSl8eFfFHnIHeOZ1+tpY904TsqHyhNy7c0Qr/33?=
 =?us-ascii?Q?WGXaNerVrnFH1gnWli7pcTaTS1FzFKrySSd1ASMAjGBTLVnbf7/6R4To3H7n?=
 =?us-ascii?Q?LNxgpY/WsdDLrB4mzDUNDt4EOq6cYNtpcPki6xepmwecVib+JEnnNsDMplTx?=
 =?us-ascii?Q?q/yjdUEdAJAxPeUz0WLR4zc4jwpCqzdIHAjDuYm9hljwV3tONoABJ6IBDy9D?=
 =?us-ascii?Q?Zk+/wYLh44qUn0DKdkYocH5E2JeZDkivfQHkXjAH6wdz1wyuCbv32RPh6suG?=
 =?us-ascii?Q?IQUdGwhHt5hn7z8Vd7nbaJ0RNm07QuWGfD6OAjXAOGTRM6+qftuzypj2qlaa?=
 =?us-ascii?Q?i2QyceudPLak4PiZsqRfOhOihNEYoHZ9AH3NMoGC+10jxzTbRvXPH7y8veUE?=
 =?us-ascii?Q?RBDIPgYOMDOlxXDoUg2NKGeLCZVfkIbPWFka9L6vhLiPaq86cKlbh0zkk8AL?=
 =?us-ascii?Q?1Wiwx1UaBMgLXHkYmqthl38bUG/kYhvqf+lVSBVwbiR8ZkcAgb/SzWDafdWt?=
 =?us-ascii?Q?Zn44OnKEyx1LFOgRZNmoTpzPD6/K+Q2HjuSf27H/Yk0Z9GnBUnYqaC//QGCx?=
 =?us-ascii?Q?pJkuqfaA1eAd4N4BGmFjqDvVgH1rmkpqQXhMNfdS6ibh0hMl0Ib/3Hp3frrX?=
 =?us-ascii?Q?UqJ8JTy5f46BL5Cc76AwqIJNgF/5kcsQSf/5tr61knymApkAVda9CBXvdtOK?=
 =?us-ascii?Q?o/IKE1c9OqFESLZxqjU+8OwbJuqwHxh6tJR5L6PlbQ3wfK+u9qavDXfWHaig?=
 =?us-ascii?Q?Ok8UxmKq9MDXZTNC+EK8XRIY/zUKviBHb2OnMugaVFSpEv/4xoP5vE4W/4Qg?=
 =?us-ascii?Q?HwtOIwe7rXG4Re9JENPqhla5+b3/MSDi7xy2ATGQ0zzGN5TFYpEkXxIOos6L?=
 =?us-ascii?Q?QKd0zd90FeSz5Pg2XB9nOU3qX0ni+/BFg7vG5MG8DzmGIe3DTX1P4wFbw7MR?=
 =?us-ascii?Q?czOukSBgF8rxpKLu3WsbyXi7pnga4cYUUrkd+ouuDKw8wggXaxMQsPKKNWQu?=
 =?us-ascii?Q?65CbOI/sPlH4ToYqi0rc0X8w0dnNndhv3mu4sSZ8FQo0HzRCiCPvJ3R4KABN?=
 =?us-ascii?Q?cfJGJRUHMzwJRvYkSw1PUqBCu3H+qxoNCqGm/zI10RVwttxw2juvqFCHnrBq?=
 =?us-ascii?Q?Znz3XJVNjFiVY8H8lYom+hmFERjShJjQy3raeVpS+Rs+DXmpiphud0gZLCSD?=
 =?us-ascii?Q?FBY0x2/zwFs6sEtBbQnZUtUZ717Dz/z5hefQhBu0KvC0RCJb4ZujHGfnrfja?=
 =?us-ascii?Q?eRfN8a77GCrXd0E/v3J1ReNX0Ak3KmarVLj5DWvlUykL55eG6/RbIhDC0sRE?=
 =?us-ascii?Q?WPkMguaULD6zDVrIaNZUvaH3rwlSWG0O9vGH9yxAKcMKgStzKuP5l8PfgOqd?=
 =?us-ascii?Q?gWH4VP/9VVNb3lcZepUFCqMCSYujR2KoWcBw+SIe7b7Hgik+LULLBxR0LMhA?=
 =?us-ascii?Q?yEiR3U4Dpz+ITcs0FDhw3knFxcEHWnRx/lMZ4LUKLIc4xjIgKp9bJJRjLAF7?=
 =?us-ascii?Q?u4srkqUPuhijFIzphswmh2VzZ63cLkM=3D?=
X-Exchange-RoutingPolicyChecked:
	Cwwc9/1ZytYPz1eKsQwAAPDjc7tKvvap2/sBAzl/2uHUQADO8cdLt34d8t80uEiA0Ps6cuM2Z+0LVKXKICJQi2uTnGwYLqHaN1AuRzPDb52qYb7lFJtgnUPUA1bYdSwhcCGmvW5TZtrtyal75STwS+F2l6XAmIJWDgQAVrca+rhr04J36VCJLAPeP2AfGEcI28YQyy4rLdgk7HSxDu1qvS7rjZ6QN9MU0qlyIORsEIHoFLq394kfLeaXdjVStbDjN0ZzY21/030sIKEECcpR9Rgx+2HbwoNzS3GnbtBqwDaiNICPU4uHKfEkN0E8QVmQ1HCJ5MQdngAoZPnvpY1/+g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	C78maQDtyIIGyWbwZwimNMp48T0Oz0lnFq6zcl/CB6fFApZ9oyX8alzOhO29To7tX1mQ/aQre5u1GKfUZifYhOOrTRQv3I+qHD4wwRF98GxcgmK30DI8WZVDnO5O90V/erDrcWMrjFMZEddNjUv/Uo8Qha1otMEqSzCo3QKExbMzdL+CuwGDacCd7i8bneyewqOL6oVWG2jrOE1LQtGwTFa9Up5Or6zUN0X4VCyf7Ffyn5FLGDKhIrvGcjdLpwmfwYr76M5qEd7/Wd7ImDxIobC3BtqUTrkFLjmZ9YVDx29Lb82WBAY6RPM2cb8lvegIjfksJ7N1BBi7zPFQxQ+K7uOh1np6ODHqoxeubc5lEHkMv9X6XSM3dADI/WXU9bpiQFjdkCU/qvi4seD8VAzxfV2gY555U2tnXVFiOAauJQdr4shn7YOwjE3pKGviyR22vlbz+aHfyzNi2wTDIy9qzLVfUb61SY60dZH8Y9ZpRr191rj/Gdl8IBok1zvQ22BQ4QsCEpEVBXW7oAaeWY5CvA782iBiRgJ+3JrRumj4u1zcTKQEmHYCcJ8y3OgQodaU3fwwbUTGQGy7Js81cDWDnEWIUzJRjQGIHZENDKoUS2I=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ef3c18a-4688-432d-cafb-08df5c183e59
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:32:10.5940
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0sB5tQILcwkwFZmubxpGDjNT88ZdWttzKcrCWavfRDlahqS/GPcihyGibZ/d3iGjc5j6ZiyopIQ6fSYT4CBkvhuURYCWXGdgBMGEqSdJUlw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7305
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 adultscore=0 phishscore=0 mlxscore=0 mlxlogscore=999 malwarescore=0
 lowpriorityscore=0 suspectscore=0 bulkscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170033
X-Proofpoint-GUID: u4rbikhqXz2hsqLsbr3ros29R-fuzGec
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX7g9zbdwVWh7v
 ea8JkEHZGIbRaFGswleaBbGzoGdoYxgm/GllJ5X9z90heZ9N5n1F9v5l/gpTDXeD3otV/SylK5z
 iwlvvQTfAPRcJoCg1OeWErNRSwj16hCOkK0oHpIYqEscu912ZAwv
X-Proofpoint-ORIG-GUID: u4rbikhqXz2hsqLsbr3ros29R-fuzGec
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX4m857UoiBgzM
 Fq4U9wolEVG/XfaexYYB7WUQkK3XjLfNtdVwbroUDQdIUe8HbO7eHtSBOllRU1wiiSwKYzoUu8L
 Jw+I0WLT9p+BpziSxowXQwEliKCRg5Lz9sMD0ny7UBxbt78siouIqBK+dI23zkTleJ7mu8lI2rB
 Z4DMWN9qdhBI9C1l2VRJz6ut51LQ+meB5/+14bfSCHHbZZB2prfR++Zc84Vq7ytgNBauT71y0Xd
 liY/6BsXV2SqaOyHm6KHuT3fEzvrsFfao4eKUkNZ6CUTkh95C6P3jB1Kfjh0gQrRzR/VcQatUoU
 c5cEMrEfTnEJB3KK11IDyQQioTLnUz/kpVfpEZ+MYXbUk3aIfI85cZ6MSzKzxkzsKHLGb8kBpeS
 5LuGedGpW643+YKFtGsUZ5j27D4e4MhZho42AO9kD9Y/iOG+SA66XuK7TgidJtqrFvqfnMQaaLG
 WlhahcCKrORKxvmXofne8pWLdOwO5tp/yTTueprU=
X-Authority-Analysis: v=2.4 cv=MqTHeGae c=1 sm=1 tr=0 ts=6b239e0f b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=yPCof4ZbAAAA:8 a=Iy1LvBhLp5jPUMuYiwAA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12091

When global_var is enabled by pahole, DATASECs are emitted for
non-percpu sections. The percpu DATASEC is required for the verifier in
the kernel, but the other DATASECs only serve to provide the locations
of global variables, which are already provided by kallsyms.

There can be ambiguities when there are multiple variables sharing the
same name (e.g. static globals), because we don't know which symbol each
VAR is associated with. DATASEC can provide the association between a
VAR and the memory address, so there is an argument to be made for
retaining DATASEC.

However, even with DATASEC providing that association, unless we know
the CU where the static global is defined, we cannot meaningfully
resolve ambiguities between static globals. In practice, there are quite
few overlaps in global variables that debuggers care about: the naive
approach of matching a kallsyms entry with a VAR works well.

So for now, filter out non-percpu DATASEC entries. To do this, add a
color for types to be dropped entirely from BTF. Use the existing
splitting and remapping machinery when types need to be dropped. Special
care needs to be taken for remap(): now that types can be dropped, it's
possible for a type_id from the source BTF to have no type_id in the
output. This error (filtering a type which others depend on) should be
caught to future-proof things.

Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
---
 tools/bpf/resolve_btfids/btf_colors.c | 60 ++++++++++++++++-----------
 tools/bpf/resolve_btfids/btf_colors.h |  1 +
 tools/bpf/resolve_btfids/main.c       | 56 ++++++++++++++++++-------
 3 files changed, 78 insertions(+), 39 deletions(-)

diff --git a/tools/bpf/resolve_btfids/btf_colors.c b/tools/bpf/resolve_btfids/btf_colors.c
index 92d23dc3f8db0..56e76c1e0fd38 100644
--- a/tools/bpf/resolve_btfids/btf_colors.c
+++ b/tools/bpf/resolve_btfids/btf_colors.c
@@ -56,7 +56,7 @@ static int cmp_loc(const void *a, const void *b)
 	return 0;
 }
 
-static void remap(struct btf *btf, const __u32 *id_map, __u32 src_start_id)
+static int remap(struct btf *btf, const __u32 *id_map, __u32 src_start_id)
 {
 	const struct btf *base = btf__base_btf(btf);
 	__u32 start_id = base ? btf__type_cnt(base) : 1;
@@ -70,18 +70,22 @@ static void remap(struct btf *btf, const __u32 *id_map, __u32 src_start_id)
 		btf_field_iter_init(&it, t, BTF_FIELD_ITER_IDS);
 		while ((id = btf_field_iter_next(&it))) {
 			/* Void and types in the original ancestor are unchanged. */
-			if (*id >= src_start_id)
-				*id = id_map[*id - src_start_id];
+			if (*id < src_start_id)
+				continue;
+			*id = id_map[*id - src_start_id];
+			if (!*id)
+				return -EINVAL;
 		}
 		if (btf_is_locsec(t))
 			qsort(btf_locsec_locs(t), btf_vlen(t), sizeof(struct btf_loc), cmp_loc);
 	}
+	return 0;
 }
 
 /*
- * Split the `src` into `main_out` base and `extra_out`,
- * according to `colors` array. Relative ordering remains
- * the same as in `src`.
+ * Split and filter the `src` into `main_out` base and `extra_out`,
+ * according to `colors` array. If `extra_out` is NULL, no split
+ * is done. Relative ordering remains the same as in `src`.
  */
 int btf_split_by_color(struct btf *src, const __u8 *colors,
 		       struct btf **main_out, struct btf **extra_out)
@@ -97,17 +101,18 @@ int btf_split_by_color(struct btf *src, const __u8 *colors,
 	int err = -ENOMEM;
 
 	*main_out = NULL;
-	*extra_out = NULL;
-	id_map = malloc((type_cnt - start_id ?: 1) * sizeof(*id_map));
+	if (extra_out)
+		*extra_out = NULL;
+	id_map = calloc(type_cnt - start_id ?: 1, sizeof(*id_map));
 	if (!id_map)
 		return -ENOMEM;
 	main_btf = btf__new_empty_opts(&opts);
 	if (!main_btf)
 		goto out;
 	btf__set_endianness(main_btf, btf__endianness(src));
-	/* Copy MAIN and SHARED marked types to `main_out`. */
+	/* Copy all types that belong in main BTF. */
 	for (i = start_id; i < type_cnt; i++) {
-		if (colors[i] == BTF_COLOR_LOC)
+		if (colors[i] == BTF_COLOR_LOC || colors[i] == BTF_COLOR_DROP)
 			continue;
 		err = btf__add_type(main_btf, src, btf__type_by_id(src, i));
 		if (err < 0)
@@ -118,23 +123,30 @@ int btf_split_by_color(struct btf *src, const __u8 *colors,
 	 * Copy LOC marked types to `extra_out`.
 	 * `main_btf` types count is stable at this point.
 	 */
-	extra_btf = btf__new_empty_split(main_btf);
-	if (!extra_btf) {
-		err = -ENOMEM;
-		goto out;
-	}
-	for (i = start_id; i < type_cnt; i++) {
-		if (colors[i] != BTF_COLOR_LOC)
-			continue;
-		err = btf__add_type(extra_btf, src, btf__type_by_id(src, i));
-		if (err < 0)
+	if (extra_out) {
+		extra_btf = btf__new_empty_split(main_btf);
+		if (!extra_btf) {
+			err = -ENOMEM;
+			goto out;
+		}
+		for (i = start_id; i < type_cnt; i++) {
+			if (colors[i] != BTF_COLOR_LOC)
+				continue;
+			err = btf__add_type(extra_btf, src, btf__type_by_id(src, i));
+			if (err < 0)
+				goto out;
+			id_map[i - start_id] = err;
+		}
+		err = remap(extra_btf, id_map, start_id);
+		if (err)
 			goto out;
-		id_map[i - start_id] = err;
 	}
-	remap(main_btf, id_map, start_id);
-	remap(extra_btf, id_map, start_id);
+	err = remap(main_btf, id_map, start_id);
+	if (err)
+		goto out;
 	*main_out = main_btf;
-	*extra_out = extra_btf;
+	if (extra_out)
+		*extra_out = extra_btf;
 	free(id_map);
 	return 0;
 out:
diff --git a/tools/bpf/resolve_btfids/btf_colors.h b/tools/bpf/resolve_btfids/btf_colors.h
index 311795492429a..89f3d34a623b9 100644
--- a/tools/bpf/resolve_btfids/btf_colors.h
+++ b/tools/bpf/resolve_btfids/btf_colors.h
@@ -9,6 +9,7 @@ enum btf_color {
 	BTF_COLOR_MAIN = 1,
 	BTF_COLOR_LOC = 2,
 	BTF_COLOR_SHARED = BTF_COLOR_MAIN | BTF_COLOR_LOC,
+	BTF_COLOR_DROP,
 };
 
 #define BTF_SHA256_DIGEST_LENGTH	32
diff --git a/tools/bpf/resolve_btfids/main.c b/tools/bpf/resolve_btfids/main.c
index c2709becf3e03..109c5e1c14ff0 100644
--- a/tools/bpf/resolve_btfids/main.c
+++ b/tools/bpf/resolve_btfids/main.c
@@ -1829,19 +1829,50 @@ static int color_btf(struct object *obj, __u8 *colors)
 	return 0;
 }
 
-static int extract_extra_btf(struct object *obj)
+static bool filter_btf(struct object *obj, __u8 *colors)
 {
-	struct btf *btf = obj->btf, *main_btf, *extra_btf;
+	struct btf *btf = obj->btf;
+	const struct btf *base = btf__base_btf(btf);
+	__u32 start_id = base ? btf__type_cnt(base) : 1;
+	__u32 type_cnt = btf__type_cnt(btf), i;
+	bool types_filtered = false;
+
+	for (i = start_id; i < type_cnt; i++) {
+		const struct btf_type *t = btf__type_by_id(btf, i);
+
+		/* Only keep the DATASEC used to identify per-CPU variables. */
+		if (btf_is_datasec(t) &&
+		    strcmp(btf__name_by_offset(btf, t->name_off), ".data..percpu")) {
+			colors[i] = BTF_COLOR_DROP;
+			types_filtered = true;
+		}
+	}
+	return types_filtered;
+}
+
+static int filter_and_extract_extra_btf(struct object *obj)
+{
+	struct btf *btf = obj->btf, *main_btf, *extra_btf = NULL;
 	__u8 *colors;
-	int err;
+	bool types_filtered;
+	int err = 0;
 
 	colors = calloc(btf__type_cnt(btf), sizeof(*colors));
 	if (!colors)
 		return -ENOMEM;
-	err = color_btf(obj, colors);
-	if (err)
+	if (obj->extract_extra) {
+		err = color_btf(obj, colors);
+		if (err)
+			goto out;
+	}
+	types_filtered = filter_btf(obj, colors);
+
+	/* Skip splitting and remapping if it will be a no-op */
+	if (!types_filtered && !obj->extract_extra)
 		goto out;
-	err = btf_split_by_color(btf, colors, &main_btf, &extra_btf);
+
+	err = btf_split_by_color(btf, colors, &main_btf,
+				 obj->extract_extra ? &extra_btf : NULL);
 	if (!err) {
 		obj->orig_btf = btf;
 		obj->btf = main_btf;
@@ -1947,15 +1978,10 @@ static int finalize_btf(struct object *obj)
 		return err;
 	}
 
-	if (obj->extract_extra) {
-		err = extract_extra_btf(obj);
-		if (err) {
-			pr_err("FAILED to extract extra BTF: %s\n", strerror(-err));
-			return err;
-		}
-	}
-
-	return 0;
+	err = filter_and_extract_extra_btf(obj);
+	if (err)
+		pr_err("FAILED to filter BTF: %s\n", strerror(-err));
+	return err;
 }
 
 static inline int make_out_path(char *buf, u32 buf_sz, const char *in_path, const char *suffix)
-- 
2.52.0

